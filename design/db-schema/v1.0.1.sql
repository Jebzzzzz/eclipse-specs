-- =============================================================================
-- Eclipse / OJT Chronicle — Forward Migration (v1.0.1)
-- Target: Supabase PostgreSQL (applies additively on top of v1.0.0.sql)
--
-- Scope:
--   - UR2 / FR 2.1 (Use Case B, d, e): Baseline Administrator account & role management
--   - UR9 / FR 9.1–9.2 (Use Case I, p, q, r): Student Pro subscription, one-time
--     Report Export & AI Pack entitlements, and PayMongo payment receipts
--   - Aligns with: analysis/business-requirements.md, analysis/use-case-model.md,
--     analysis/monetization-and-unit-economics.md, and design/db-design-choices.md
--
-- Security invariants:
--   1. Clients cannot self-escalate `profiles.role` or reactivate `is_active`;
--      a BEFORE UPDATE trigger rejects changes unless invoked via `service_role`.
--   2. Clients have read-only (`SELECT`) access to their own `subscriptions`,
--      `entitlement_packs`, and `payment_receipts`; all writes run server-side
--      via verified PayMongo webhook / checkout Edge Functions (`service_role`).
--   3. Direct client `DELETE` remains revoked on all new tables.
-- =============================================================================

BEGIN;

-- -----------------------------------------------------------------------------
-- 1. Closed-Vocabulary Enums
-- -----------------------------------------------------------------------------

DO $$
BEGIN
  CREATE TYPE public.app_user_role AS ENUM ('student', 'admin');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

DO $$
BEGIN
  CREATE TYPE public.plan_code AS ENUM ('free', 'student_pro', 'export_ai_pack');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

DO $$
BEGIN
  CREATE TYPE public.subscription_status AS ENUM (
    'pending',
    'active',
    'past_due',
    'canceled',
    'expired'
  );
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

DO $$
BEGIN
  CREATE TYPE public.payment_channel AS ENUM ('gcash', 'maya', 'card', 'other');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

DO $$
BEGIN
  CREATE TYPE public.payment_status AS ENUM (
    'pending',
    'paid',
    'failed',
    'canceled',
    'refunded'
  );
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- -----------------------------------------------------------------------------
-- 2. Additive Role & Account Status Columns on `profiles` (UR2 / FR 2.1)
-- -----------------------------------------------------------------------------

ALTER TABLE public.profiles
  ADD COLUMN IF NOT EXISTS role           public.app_user_role NOT NULL DEFAULT 'student',
  ADD COLUMN IF NOT EXISTS is_active      boolean              NOT NULL DEFAULT true,
  ADD COLUMN IF NOT EXISTS deactivated_at timestamptz;

CREATE INDEX IF NOT EXISTS idx_profiles_role_active
  ON public.profiles (role, is_active)
  WHERE archived_at IS NULL;

-- Prevent authenticated clients from self-escalating `role` or altering `is_active`
CREATE OR REPLACE FUNCTION public.protect_profile_role_and_status()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
  IF current_setting('role', true) IS DISTINCT FROM 'service_role' THEN
    IF NEW.role IS DISTINCT FROM OLD.role
       OR NEW.is_active IS DISTINCT FROM OLD.is_active
       OR NEW.deactivated_at IS DISTINCT FROM OLD.deactivated_at THEN
      RAISE EXCEPTION 'Profile role and account status can only be modified by an administrator service.'
        USING ERRCODE = '42501';
    END IF;
  END IF;
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_profiles_protect_role_and_status ON public.profiles;
CREATE TRIGGER trg_profiles_protect_role_and_status
  BEFORE UPDATE ON public.profiles
  FOR EACH ROW EXECUTE FUNCTION public.protect_profile_role_and_status();

-- -----------------------------------------------------------------------------
-- 3. Billing & Entitlement Tables (UR9 / FR 9.1–9.2)
-- -----------------------------------------------------------------------------

-- 3.1 subscriptions
-- Tracks recurring Student Pro subscriptions (PHP 69/month via PayMongo).
CREATE TABLE IF NOT EXISTS public.subscriptions (
  id                       bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid                     uuid NOT NULL UNIQUE DEFAULT gen_random_uuid(),
  user_uuid                uuid NOT NULL,
  plan_code                public.plan_code NOT NULL DEFAULT 'student_pro',
  status                   public.subscription_status NOT NULL DEFAULT 'pending',
  price_centavos           integer NOT NULL CHECK (price_centavos >= 0),
  currency                 text NOT NULL DEFAULT 'PHP',
  current_period_start     timestamptz,
  current_period_end       timestamptz,
  cancel_at_period_end     boolean NOT NULL DEFAULT false,
  canceled_at              timestamptz,
  provider                 text NOT NULL DEFAULT 'paymongo',
  provider_subscription_id text,
  created_by               uuid,
  created_at               timestamptz NOT NULL DEFAULT now(),
  updated_at               timestamptz NOT NULL DEFAULT now(),
  archived_at              timestamptz,
  CONSTRAINT subscriptions_pkey PRIMARY KEY (id)
);

CREATE INDEX IF NOT EXISTS idx_subscriptions_user_live
  ON public.subscriptions (user_uuid, status)
  WHERE archived_at IS NULL;

-- Enforce at most one live active Student Pro subscription per user
CREATE UNIQUE INDEX IF NOT EXISTS idx_subscriptions_one_active_per_user
  ON public.subscriptions (user_uuid)
  WHERE status = 'active' AND archived_at IS NULL;

-- 3.2 entitlement_packs
-- Tracks one-time Report Export & AI Pack purchases (PHP 99; 100 AI credits + 5 DOCX exports).
CREATE TABLE IF NOT EXISTS public.entitlement_packs (
  id                  bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid                uuid NOT NULL UNIQUE DEFAULT gen_random_uuid(),
  user_uuid           uuid NOT NULL,
  plan_code           public.plan_code NOT NULL DEFAULT 'export_ai_pack',
  ai_credits_total    integer NOT NULL DEFAULT 100 CHECK (ai_credits_total >= 0),
  ai_credits_used     integer NOT NULL DEFAULT 0 CHECK (ai_credits_used >= 0 AND ai_credits_used <= ai_credits_total),
  docx_exports_total  integer NOT NULL DEFAULT 5 CHECK (docx_exports_total >= 0),
  docx_exports_used   integer NOT NULL DEFAULT 0 CHECK (docx_exports_used >= 0 AND docx_exports_used <= docx_exports_total),
  expires_at          timestamptz NOT NULL,
  receipt_uuid        uuid,
  created_by          uuid,
  created_at          timestamptz NOT NULL DEFAULT now(),
  updated_at          timestamptz NOT NULL DEFAULT now(),
  archived_at         timestamptz,
  CONSTRAINT entitlement_packs_pkey PRIMARY KEY (id)
);

CREATE INDEX IF NOT EXISTS idx_entitlement_packs_user_live
  ON public.entitlement_packs (user_uuid, expires_at)
  WHERE archived_at IS NULL;

-- 3.3 payment_receipts
-- Immutable ledger of PayMongo checkout sessions and settled payments.
CREATE TABLE IF NOT EXISTS public.payment_receipts (
  id                   bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid                 uuid NOT NULL UNIQUE DEFAULT gen_random_uuid(),
  user_uuid            uuid NOT NULL,
  subscription_uuid    uuid,
  entitlement_pack_uuid uuid,
  plan_code            public.plan_code NOT NULL,
  amount_centavos      integer NOT NULL CHECK (amount_centavos >= 0),
  currency             text NOT NULL DEFAULT 'PHP',
  payment_channel      public.payment_channel NOT NULL DEFAULT 'gcash',
  status               public.payment_status NOT NULL DEFAULT 'pending',
  provider             text NOT NULL DEFAULT 'paymongo',
  provider_checkout_id text NOT NULL,
  provider_payment_id  text,
  idempotency_key      text NOT NULL,
  paid_at              timestamptz,
  created_by           uuid,
  created_at           timestamptz NOT NULL DEFAULT now(),
  updated_at           timestamptz NOT NULL DEFAULT now(),
  archived_at          timestamptz,
  CONSTRAINT payment_receipts_pkey PRIMARY KEY (id)
);

CREATE UNIQUE INDEX IF NOT EXISTS idx_payment_receipts_checkout_id
  ON public.payment_receipts (provider_checkout_id)
  WHERE archived_at IS NULL;

CREATE UNIQUE INDEX IF NOT EXISTS idx_payment_receipts_idempotency
  ON public.payment_receipts (idempotency_key)
  WHERE archived_at IS NULL;

CREATE INDEX IF NOT EXISTS idx_payment_receipts_user_live
  ON public.payment_receipts (user_uuid, created_at DESC)
  WHERE archived_at IS NULL;

-- -----------------------------------------------------------------------------
-- 4. Attach `set_updated_at` Triggers
-- -----------------------------------------------------------------------------

DROP TRIGGER IF EXISTS trg_subscriptions_set_updated_at ON public.subscriptions;
CREATE TRIGGER trg_subscriptions_set_updated_at
  BEFORE UPDATE ON public.subscriptions
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

DROP TRIGGER IF EXISTS trg_entitlement_packs_set_updated_at ON public.entitlement_packs;
CREATE TRIGGER trg_entitlement_packs_set_updated_at
  BEFORE UPDATE ON public.entitlement_packs
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

DROP TRIGGER IF EXISTS trg_payment_receipts_set_updated_at ON public.payment_receipts;
CREATE TRIGGER trg_payment_receipts_set_updated_at
  BEFORE UPDATE ON public.payment_receipts
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- -----------------------------------------------------------------------------
-- 5. Row Level Security (RLS) & Least-Privilege Grants
-- -----------------------------------------------------------------------------

ALTER TABLE public.subscriptions     ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.entitlement_packs ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.payment_receipts  ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON public.subscriptions     FROM anon, authenticated;
REVOKE ALL ON public.entitlement_packs FROM anon, authenticated;
REVOKE ALL ON public.payment_receipts  FROM anon, authenticated;

-- Students can read only their own billing/entitlement rows;
-- all inserts/updates execute via Edge Functions using `service_role`.
GRANT SELECT ON public.subscriptions     TO authenticated;
GRANT SELECT ON public.entitlement_packs TO authenticated;
GRANT SELECT ON public.payment_receipts  TO authenticated;

DROP POLICY IF EXISTS "subscriptions_select_own" ON public.subscriptions;
CREATE POLICY "subscriptions_select_own"
  ON public.subscriptions FOR SELECT
  TO authenticated
  USING (user_uuid = auth.uid());

DROP POLICY IF EXISTS "entitlement_packs_select_own" ON public.entitlement_packs;
CREATE POLICY "entitlement_packs_select_own"
  ON public.entitlement_packs FOR SELECT
  TO authenticated
  USING (user_uuid = auth.uid());

DROP POLICY IF EXISTS "payment_receipts_select_own" ON public.payment_receipts;
CREATE POLICY "payment_receipts_select_own"
  ON public.payment_receipts FOR SELECT
  TO authenticated
  USING (user_uuid = auth.uid());

-- -----------------------------------------------------------------------------
-- 6. Idempotent Tier & Quota Configuration Rows in `app_settings`
-- -----------------------------------------------------------------------------

INSERT INTO public.app_settings (uuid, feature, name, value, description)
VALUES
  ('00000000-0000-4000-8000-000000000204', 'billing',     'student_pro_price_centavos',   '6900',         'Student Pro monthly price in PHP centavos (PHP 69.00).'),
  ('00000000-0000-4000-8000-000000000205', 'billing',     'export_ai_pack_price_centavos','9900',         'One-time Report Export & AI Pack price in PHP centavos (PHP 99.00).'),
  ('00000000-0000-4000-8000-000000000206', 'ai',          'free_requests_per_month',      '3',            'Monthly trial AI clarity requests included in Free tier.'),
  ('00000000-0000-4000-8000-000000000207', 'ai',          'openai_model',                 'gpt-4o-mini',  'Approved default server-side OpenAI model for grammar/clarity.'),
  ('00000000-0000-4000-8000-000000000208', 'attachments', 'free_max_per_entry',           '2',            'Maximum evidence images per entry on the Free tier (10 on Pro/Pack).'),
  ('00000000-0000-4000-8000-000000000209', 'billing',     'pack_ai_credits',              '100',          'AI clarity credits included in one-time Report Export & AI Pack.'),
  ('00000000-0000-4000-8000-000000000210', 'billing',     'pack_docx_exports',            '5',            'Browser DOCX report exports included in one-time Report Export & AI Pack.')
ON CONFLICT (uuid) DO NOTHING;

COMMIT;

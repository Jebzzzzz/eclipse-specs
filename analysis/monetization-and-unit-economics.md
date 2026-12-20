# Monetization, Tier Entitlements & Unit Economics

> **Project:** Eclipse / OJT Chronicle (`ECL`)
> **Team:** Noecier
> **Alignment:** Consistent with `planning/feasibility-analysis.md`, `analysis/business-requirements.md` (UR9 / FR 9.1–9.2), `design/db-schema/v1.0.0.sql`, and additive migration `design/db-schema/v1.0.1.sql`.
> **Status:** Approved pre-launch specification (no live production revenue or actual billing telemetry yet).

---

## 1. Product Tier & Feature-Gating Matrix (Closes Gap `G-09`)

To protect paid conversion (`S-01`) and pricing power (`S-02`) without restricting core daily habit formation, Eclipse uses a **freemium daily-logging funnel** paired with two affordable local payment options via PayMongo (GCash & Maya):

| Capability (UR / FR) | Free Tier (`PHP 0`) | Student Pro (`PHP 69 / month`) | Report Export & AI Pack (`PHP 99` one-time) | HEI Dept Portal (`PHP 36,000 / yr` + `PHP 15K` setup · Y5–10) |
|---|---|---|---|---|
| **Auth, Profile & Placement Setup (UR1, UR3)** | Unlimited | Unlimited | Unlimited | Institutional cohort onboarding |
| **Daily Activity & Hours Tracking (UR4)** | Unlimited chronological entries & hours progress | Unlimited | Unlimited | Cohort progress & compliance monitoring |
| **Private Evidence Screenshots (UR5)** | Up to **2 images/entry** (`≤5 MB`, JPEG/PNG/WebP, confidentiality gate + EXIF strip) | Up to **10 images/entry** (`≤5 MB`, private Storage) | Up to **10 images/entry** for active placement | Standardized departmental evidence policy |
| **Immutable Reflections & Revisions (UR6)** | Full immutable `original_text` + latest revision view | Full timestamped revision history & prior-version recovery | Full timestamped revision history & recovery | Auditable provenance view (post-MVP) |
| **Guarded AI Clarity Assistance (UR7)** | **3 trial requests/month** *(demo opt-in consent & side-by-side review)* | Up to **20 requests/day** (`app_settings.ai.requests_per_day`, fair-use soft cap 200/mo) | **100 AI clarity credits** (valid for 1 OJT term / 6 months) | Pooled departmental AI quota |
| **Browser DOCX Report Export (UR8)** | On-screen summary preview only (no `.docx` download) | **Unlimited** report-ready `.docx` downloads with captioned figures | **Up to 5** report-ready `.docx` exports for final submission | Standardized HEI report templates |
| **Right to Erase (UR1 / FR 1.3)** | Full permanent account & storage erasure (`delete-account`) | Full permanent erasure | Full permanent erasure | Institutional retention compliance |

### Why This Gating Structure De-Risks `S-01` and `S-02`
- **Zero Friction to Daily Habit:** Free daily logging + hours tracking lets OJT students adopt the app on Day 1 without a paywall.
- **High-Value Conversion Trigger:** Students who need polished reflections and submission-ready `.docx` reports with captioned figures convert naturally either to **Student Pro (`PHP 69/mo`)** during the internship or to the **one-time `PHP 99` Pack** at semester end—capturing price-sensitive students without discounting `PHP 69/mo`.

---

## 2. Verified Per-Student Unit Economics (Closes Gap `G-10`, Mitigates `S-05`)

### Official Model Pricing Assumption (Locked via ADR in `01_ARCHITECTURE.md`)
- **Primary Model:** OpenAI **`gpt-4o-mini`** — official API rate **$0.15 per 1M input tokens** and **$0.60 per 1M output tokens** (fallback/upgrade option: `gpt-4.1-mini` at `$0.40 / $1.60` per 1M tokens).
- **Illustrative FX Benchmark:** `PHP 58.00 = USD 1.00` (explicitly labeled planning rate; re-verify at launch).
- **Average AI Clarity Request Payload:** ~`500` input tokens (system guardrail prompt + 150–250 word student activity description) and ~`400` output tokens (clarity-improved suggestion).

$$\text{Cost per AI Request} = \frac{500 \times \$0.15 + 400 \times \$0.60}{1{,}000{,}000} = \$0.000315 \approx \text{PHP } 0.0183$$

### Monthly Contribution Margin — Student Pro (`PHP 69.00 / month`)

| Cost Component | Typical Active User (`100` AI reqs/mo) | Heavy User (`200` AI reqs/mo) | Worst-Case Cap Saturation (`20/day × 30d = 600` reqs/mo) | Source / Basis |
|---|---:|---:|---:|---|
| **Gross Subscription Revenue** | **PHP 69.00** | **PHP 69.00** | **PHP 69.00** | `feasibility-analysis.md` |
| PayMongo Gateway Fee (`~2.5%`) | -PHP 1.73 | -PHP 1.73 | -PHP 1.73 | `feasibility-analysis.md` |
| BIR Percentage Tax (`3.0%` gross) | -PHP 2.07 | -PHP 2.07 | -PHP 2.07 | `feasibility-analysis.md` |
| OpenAI `gpt-4o-mini` Inference | -PHP 1.83 | -PHP 3.65 | -PHP 10.96 | Verified `$0.15/$0.60` per 1M tokens @ PHP 58/USD |
| Marginal Supabase Storage/Egress | -PHP 1.50 | -PHP 1.50 | -PHP 1.50 | Compressed WebP/JPEG (`~10–30 MB/student`) on Supabase Pro |
| **Net Contribution Margin / Sub** | **PHP 61.87 (89.7%)** | **PHP 60.05 (87.0%)** | **PHP 52.74 (76.4%)** | **Highly resilient gross margin** |

### Contribution Margin — Report Export & AI Pack (`PHP 99.00` One-Time)
- Gross Receipt: `PHP 99.00`
- Less PayMongo (`2.5%` = `PHP 2.48`) & BIR Percentage Tax (`3.0%` = `PHP 2.97`)
- Less `100` included `gpt-4o-mini` AI clarity requests (`PHP 1.83`) + marginal storage (`PHP 1.50`)
- **Net Contribution Margin / Pack:** **`PHP 90.22` (`91.1%`)** (DOCX export runs 100% client-side in the browser at `PHP 0` server compute cost).

### AI Spend Budget Alignment Check (`feasibility-analysis.md`)
- **Years 1–3 OpenAI Budget:** `PHP 12,000 / year` (`PHP 1,000 / month`) → funds **`~655,000` `gpt-4o-mini` requests/year** (`>54,000/month`), comfortably covering `200` to `850` Student Pro subscribers + `400` to `1,200` pack buyers at realistic usage with a server-side global spend circuit breaker.
- **Years 4–10 OpenAI Budget:** `PHP 60,000 / year` (`PHP 5,000 / month`) → funds **`~3.28M` requests/year**, supporting `1,700` Student Pro subscribers + `2,200` pack buyers + `12` HEI departments.

---

## 3. Hard AI Cost Guardrails (Enforced in `enhance-description`)
1. **Per-User Daily Cap:** Enforced via `ai_usage` table against `app_settings.ai.requests_per_day` (default `20/day`; configurable per plan tier in `v1.0.1.sql`).
2. **Input Length Cap:** Reject or trim drafts exceeding `4,000` characters server-side before invoking OpenAI.
3. **Idempotency:** Enforce `request_id` deduplication so retries/double-clicks never trigger duplicate OpenAI billing (`08_API.md`).
4. **Global Monthly Budget Circuit Breaker:** Configure OpenAI organization hard monthly billing limit aligned with `PHP 1,000/mo` (Y1–3) / `PHP 5,000/mo` (Y4–10) and alert Technical Lead at `75%` consumption.

---

## 4. Remaining Unmeasured Commercial Metrics
- Empirical **CAC** (Facebook/TikTok campus ads), **Free → Pro conversion %**, **monthly churn**, and **real-world average AI requests per active student** remain unmeasured pre-launch and must be instrumented once the campus pilot launches (`planning/validation-protocol.md`).

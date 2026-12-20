# Financial Sensitivity & Schedule Risk Mitigation Plan

> **Project:** Eclipse / OJT Chronicle (`ECL`)
> **Team:** Noecier
> **Baseline Reference:** `planning/feasibility-analysis.md` (Conservative 5% growth, 10% discount rate, Default full-salary benchmark, PHP: `Y0 = -PHP 41,330`, `First Surplus = Y3 (+PHP 459,367)`, `Full Payback = Y9`, `10-Yr NPV = +PHP 148,712`)
> **Purpose:** Documents concrete, spec-level operational controls that eliminate the razor-thin `1.87%` adoption margin of safety and Year 4 payroll cliff identified during pitch-deck sensitivity auditing (`S-01` through `S-06`), without altering or fabricating the approved baseline financial model.

---

## 1. Verified Sensitivity Exposure Summary

From `planning/feasibility-analysis.md` and Python break-even verification on the approved CSV cash flows:

| ID | Risk Driver | Verified Baseline Impact | Structural Vulnerability |
|---|---|---|---|
| **S-01** | **Student Paid Adoption (`-25%`)** | **NPV `-PHP 1,836,390`** (no payback; `-PHP 1.99M` swing) | Baseline breaks even at **98.13%** of projected adoption (only **1.87%** margin of safety) because fixed Y4–10 salaries (`PHP 1.44M/yr`) trigger unconditionally. |
| **S-02** | **Lower Pricing (`-20%`)** | **NPV `-PHP 1,439,369`** (no payback) | Unvalidated willingness-to-pay and unstated free-vs-paid gating risk downward pricing pressure. |
| **S-03** | **1-Year Launch Delay** | **NPV `-PHP 1,479,884`** (no payback) | Spec-stage repos have no committed code yet; delaying launch pushes inflows back while fixed overhead accrues. |
| **S-04** | **Premature Headcount (`+1 Web Dev` Y4–10)** | **NPV `-PHP 1,242,903`** (no payback); Balanced/Growth/Aggressive tolerances turn `-PHP 0.48M` to `-PHP 17.87M` | Unconditional Y4 salary jump creates `-PHP 977K` (Y4) and `-PHP 405K` (Y5) deficits; extra payroll prevents recovery. |
| **S-05** | **AI API Cost Overrun** | Threatens `PHP 12K–60K/yr` AI budget if heavy model used uncapped | Unspecified OpenAI model tier and per-tier quotas. |
| **S-06** | **Schedule & Capacity Slip** | `19.2 wk` assumes `40 h/wk` solo allocation & excludes non-functional security/PWA effort | Part-time academic capacity (`20 h/wk`) doubles calendar time to ~`38 wks` unless sequenced by milestone. |

---

## 2. Five Concrete Mitigation Guardrails

### Guardrail 1 — Revenue-Gated Staged Payroll Policy (Solves `S-01`, `S-04`, and `G-11`)
Instead of switching unconditionally from stopgap honoraria (`PHP 192K/yr`) to `PHP 1.44M/yr` full salaries in Year 4 regardless of traction, Team Noecier adopts two verified contingency operating modes already modeled in `feasibility-analysis.md`:
- **Primary Startup Mode — Conventional Tech Staged Founder Draw (`+PHP 1,260,189` NPV, Payback Year 6):** Scale founder salary draw strictly with revenue milestones (`20% → 40% → 55% → 75% → 85% → 95% → 100%`). Full `100%` salaries unlock only once trailing 3-month recurring revenue sustains `≥ 1.5×` monthly payroll.
- **Lean Solo Bootstrap Mode — Solo Technical Lead (`+PHP 3,045,622` NPV, Payback Year 4):** Because the current project is executed by solo proponent Jebron R. Ortula (`G-11`), remaining solo through initial traction eliminates the Year 4–5 deficit completely and widens the adoption downside buffer from **`1.87%` to `38.4%`** (NPV stays positive even if adoption falls `38%` below plan).
- **Hiring Freeze Rule:** Zero full-time engineering hires (`+1 Web Developer`) until annualized net inflows sustainably exceed `PHP 2.0M+` (post-Y6 in baseline).

### Guardrail 2 — Dual-Anchor Packaging & Pre-Launch WTP Testing (Solves `S-02`, `G-08`, `G-09`)
- Lock the Free vs. Student Pro (`PHP 69/mo`) vs. Report Export & AI Pack (`PHP 99` one-time) entitlement matrix (`analysis/monetization-and-unit-economics.md`).
- Defend `PHP 69/mo` by routing price-sensitive semester-end students into the **`PHP 99` one-time pack** (`91.1%` contribution margin) rather than discounting monthly subscriptions.
- Run the 10-question Gabor-Granger survey (`planning/validation-protocol.md`) before committing Year 0 business registration funds (`PHP 41,330`).

### Guardrail 3 — Milestone-Locked MVP Delivery & Zero-Slip Launch (Solves `S-03`, `S-06`)
- Maintain strict MVP boundary (`UR1–UR9`; all 14 deferred items stay out of scope).
- Split W9–W20 implementation into two concrete release checkpoints so a usable student beta launches even under part-time academic constraints:
  - **Checkpoint 1 (Core Student Utility — W9–W14):** `v1.0.0` migrations, RLS/Storage, Auth, Daily Logs & Hours, Private Evidence, Immutable Reflection, Guarded `gpt-4o-mini` AI Review, Browser DOCX Export → open free campus pilot immediately (`validation-protocol.md`) to build the waitlist during development.
  - **Checkpoint 2 (Monetization & Release Gates — W15–W20):** `v1.0.1` billing/admin migrations, PayMongo GCash/Maya webhooks, `pgTAP` security suite, QA (`beta`), independent `a/b/rc` testing (`release`).

### Guardrail 4 — Server-Side `gpt-4o-mini` Cost Ceiling (Solves `S-05`, `G-10`)
- Standardize on OpenAI **`gpt-4o-mini`** (`$0.15/1M` input, `$0.60/1M` output → `~PHP 0.0183` per clarity request), yielding **`89.7%` contribution margin** at typical usage (`100 req/mo`) and **`76.4%` margin** even at `100%` daily-cap saturation (`20 req/day × 30d`).
- Enforce `4,000`-char input trim, `request_id` idempotency, per-tier quotas in `v1.0.1.sql`, and an OpenAI hard monthly spend cap aligned with `PHP 1,000/mo` (Y1–3) / `PHP 5,000/mo` (Y4–10).

### Guardrail 5 — Empirical Velocity Recalibration (Solves `S-06`, `G-12`)
- Track actual person-hours during Checkpoint 1 (first 3 implemented use cases) and recalibrate the `4.0 h/UFP` pre-implementation planning benchmark before locking external launch dates.

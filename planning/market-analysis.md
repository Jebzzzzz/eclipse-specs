# Market Analysis & Competitive Benchmark

> **Project:** Eclipse / OJT Chronicle (`ECL`)
> **Title:** Development of a Web-Based Internship Documentation and Report Preparation System using React and Supabase for On-the-Job Training Students
> **Team:** Noecier
> **Period:** 2627S1 (`2026-08-10` to `2026-12-21`)
> **Evidence Policy:** Every macro figure and competitor price below is sourced from verified public data published on or before `2026-12-21` or traced directly to approved `eclipse-specs/` artifacts. Unvalidated primary demand metrics (willingness-to-pay, conversion, churn, waitlist) remain explicitly flagged as pending field validation via `planning/validation-protocol.md`.

---

## 1. Philippine Higher Education TAM / SAM / SOM

### Verified Macro Baseline
- **Total Philippine Higher Education Enrollment:** Approximately **5.1 million students** (expanded from ~2.9 million pre-RA 10931 in 2017 and ~4.1 million in 2022; >2.3 million free-tuition beneficiaries across SUCs and LUCs) — Commission on Higher Education (CHED) data as reported via Climate Change Commission / CHED Statistical Bulletins (`https://ched.gov.ph/statistics/`).
- **Total Higher Education Institutions & Campuses:** **2,334 HEIs and campuses nationwide** (CHED HEMIS baseline: 1,619 private HEIs, 113 SUCs spanning 442 satellite campuses, 154 LUCs, and 6 Other Government Schools).
- **Regulatory Pull:** Under **CHED Memorandum Order No. 104, s. 2017** (SIPP), Philippine HEIs must formally monitor student interns, verify required training hours, and evaluate practicum performance alongside host establishments (`planning/sense-making.md`).
- **Highest-Enrollment Disciplines:** Business Administration, Education/Teacher Training, Engineering & Technology, IT-Related Disciplines, Allied Health, and Criminology — all practicum/OJT-intensive cohorts.

### Bottom-Up Market Sizing Funnel

| Market Tier | Scope Definition | Verified Scale / Estimate | Basis & Transparency Note |
|---|---|---|---|
| **TAM** *(Total Addressable Market)* | All Philippine higher-education students & CHED-covered HEI campuses | **~5.1M students** across **2,334 HEIs/campuses** | Verified CHED enrollment & HEMIS institutional baseline. |
| **SAM** *(Serviceable Available Market)* | Annual practicum/OJT-year undergraduate cohort in CHED-regulated programs | **~1.0M OJT students/year** *(derived order-of-magnitude upper bound)* | Derived as ~20% annual senior/practicum-year cohort of the ~5.1M enrollment pool (accounting for CHED-noted multi-year attrition). Exact annual OJT headcount census by year level is not published separately by CHED; treat as a conservative derived benchmark. |
| **SOM** *(Serviceable Obtainable Market — Feasibility Plan)* | Modeled paying student & HEI adoption in `planning/feasibility-analysis.md` (Y1–Y10) | **Y1–2:** 200 Student Pro/mo + 400 Packs/yr<br>**Y3–5:** 850 Student Pro/mo + 1,200 Packs/yr<br>**Y6–10:** 1,700 Student Pro/mo + 2,200 Packs/yr + **12 HEI departments/yr** | Represents **<0.2%** of the derived annual OJT cohort at Year 10 peak and **~0.5%** of Philippine HEI campuses — intentionally conservative planning assumptions pending primary conversion testing (`validation-protocol.md`). |

---

## 2. Verified Competitive Landscape & Positioning Matrix

Existing alternatives leave a structural gap for individual Philippine OJT students: general-purpose productivity tools lack internship hour tracking, privacy controls, and authorship provenance; standalone consumer AI tools are priced 10–25× above Philippine student budgets and lack pedagogical guardrails; and institutional placement suites target university career offices rather than daily student documentation friction.

| Dimension | Ad Hoc Docs & Spreadsheets *(Google Docs, Sheets, MS Word)* | Standalone Consumer AI *(ChatGPT Plus, Grammarly Pro)* | Enterprise HEI Suites *(Symplicity CSM / SIM, InPlace)* | **Eclipse (OJT Chronicle)** *(Approved MVP + Y5 HEI Path)* |
|---|---|---|---|---|
| **Primary User** | General consumer | General writer / knowledge worker | University career office & admins | **Individual OJT student (MVP)**; HEI dept portal Y5–10 |
| **Verified Public Price** | Free / school-bundled | **ChatGPT Plus:** `PHP 1,100/mo` web (`PHP 999/mo` mobile app, PH VAT-incl.)<br>**Grammarly Pro:** `$30 USD/mo` monthly or `$12 USD/mo` annual (`~PHP 700–1,750+/mo`) | Custom institutional SaaS (non-public; typical enterprise career suites `$15K–$50K+/yr`) | **`PHP 69/mo` Student Pro**<br>**`PHP 99` one-time Export & AI Pack**<br>**`PHP 36,000/yr` HEI Dept (Y5+)** |
| **PH Local Payment (GCash / Maya)** | N/A | App-store / card routing | Institutional wire / PO | **Native PayMongo (GCash & Maya)** |
| **Daily OJT Hours vs. Required Target** | Manual formulas only | None | Timesheet / approval focus | **Built-in chronological log & hours progress** |
| **Private Evidence + Confidentiality Gate** | Unmanaged folders; no notice | None | Document upload (admin-owned) | **Private RLS Storage, EXIF strip, mandatory notice** |
| **Immutable Original Text & Revision History** | Editable history; no AI provenance lock | Overwrites / unguarded generation (*PNAS 2025* risk) | Basic submission audit trail | **DB-trigger immutable `original_text` + opt-in AI accept/discard** |
| **One-Click Report-Ready DOCX w/ Captions** | Manual copy-paste assembly | Manual copy-paste | Admin compliance exports | **Client-side browser DOCX compilation** |
| **Low-Bandwidth PH Fit (`33%` broadband)** | Heavy desktop / cloud sync | Web/app; no offline image shrink | Desktop-first institutional UI | **Installable mobile-first PWA + client image compression** |

### Competitive Advantage Summary
1. **14×–25× More Affordable for Filipino Students:** At `PHP 69/month` (or `PHP 99` one-time), Eclipse sits far below localized `ChatGPT Plus` (`PHP 999–1,100/mo`) and USD-billed `Grammarly Pro` (`$12–$30 USD/mo`), using local GCash/Maya checkout.
2. **Defensible Authorship Over Punitive AI Detection:** Directly solves the bias of commercial AI detectors against non-native English writers (`Liang et al., 2023`) and unguarded AI learning loss (`Bastani et al., 2025`) by locking original student writing at the PostgreSQL trigger layer and logging every opt-in AI suggestion decision.
3. **RA 10173 & NPC Compliance Built Into the Core Schema:** Mandatory confidentiality acknowledgement, client-side EXIF stripping, private folder-prefixed Supabase Storage, explicit AI consent (`ai_consent_at`), and complete Edge Function permanent erasure (`delete-account`).

---

## 3. Remaining Unvalidated Market Evidence (Flagged Honestly)

The following primary-market metrics are **not yet measured** and must be gathered through `planning/validation-protocol.md` prior to commercial launch:
- **Student willingness-to-pay (WTP)** validation around `PHP 69/month` and `PHP 99` one-time pack.
- **Free-to-paid conversion rate**, average active OJT subscription duration (months per semester), and churn.
- **Customer acquisition cost (CAC)** via targeted Facebook and TikTok campus OJT campaigns (`PHP 24K–60K/yr` budgeted).
- **Pre-launch student waitlist sign-ups** and signed campus pilot endorsement/MOU.

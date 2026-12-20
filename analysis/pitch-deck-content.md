# Pitch Deck Content — Eclipse (OJT Chronicle)

> **Project:** Eclipse / OJT Chronicle (`ECL`) — *Development of a Web-Based Internship Documentation and Report Preparation System using React and Supabase for On-the-Job Training Students*
> **Team:** Noecier (Solo Student Proponent: Jebron R. Ortula; Project Adviser: Mr. Rodney M. Maniego Jr., DCST, Faculty of Computing, Visayas State University)
> **Academic Period:** 2627S1 (`2026-08-10` to `2026-12-21`)
> **Editable Slide Source:** `eclipse-specs/analysis/Pitch Deck.pptx`
> **Evidence Policy:** Grounded exclusively in the latest approved artifacts in `eclipse-specs/` (including verified CHED/competitor/OpenAI data in `planning/market-analysis.md`, `analysis/monetization-and-unit-economics.md`, `planning/financial-risk-mitigation.md`, and `design/db-schema/v1.0.1.sql`). No personal contact details, primary survey responses, resumes, or live financial actuals have been fabricated; remaining uncollected items are flagged transparently in slide footnotes.

---

## Baseline Design & Typography System

- **Primary Font (Sans-Serif):** **Segoe UI** *(cross-platform web alternative: Inter)* — titles, headings, KPI callouts, diagrams, UI mockup, and large body key points.
- **Secondary Font (Serif):** **Georgia** *(cross-platform alternative: Source Serif 4)* — cover tagline and editorial contrast.
- **Strict Font-Size Hierarchy (Automated-Checked in `Pitch Deck.pptx`):**
  - **Slide Titles:** `32–40 pt` Bold (`40 pt` Cover, `32–34 pt` Content Slides)
  - **Tagline (Slide 1):** `18–24 pt` (`22 pt` Georgia Italic)
  - **Headings & Hero KPIs:** `24–32 pt` Bold
  - **Body Key Points:** `18–24 pt` (**strictly `≥ 18 pt` floor**; zero paragraphs or tiny bullet lists)
  - **Footnotes & Source/Gap Notices:** `10–12 pt` (`≥ 10 pt` floor)
- **Visual Strategy:** Graphics-first (`16:9` widescreen, 13.333" × 7.5") using custom high-DPI data visuals, a spec-based OJT Chronicle PWA UI mockup on Slide 3, a TAM/SAM/SOM funnel + price benchmark chart on Slide 4, and a sensitivity-mitigated cash-flow resilience chart on Slide 5.

---

## Slide 1 — Project Name, Tagline, and Team Contact

### On-Slide Large Key Points
- **Title (`40 pt` Bold):** Eclipse (OJT Chronicle)
- **Tagline (`22 pt` Georgia Italic):** *Daily OJT logs, private evidence, guarded AI clarity, and browser DOCX reports—in one student-first PWA.*
- **Visual:** Geometric Eclipse emblem + 3 crisp stat tiles (`24–28 pt` Headings / `18 pt` Labels):
  - `React + Supabase` · Installable Web PWA
  - `16 FRs · 27 UCs` · Hardened MVP Spec
  - `35 STEEPLE` · Verified Sources
- **Team Block (`24 pt` Heading / `18 pt` Body):**
  - **Team Noecier · Visayas State University**
  - Proponent: Jebron R. Ortula (BSCS) · Adviser: Mr. Rodney M. Maniego Jr.
- **Footnote (`11 pt`):** `Flagged gap: Direct team email, website & public repo URL pending confirmation · Proposal complete (2627S1); runtime code scheduled.`

### Supporting Artifacts
- `analysis/business-logic-v1.1-proposed.md` (§1, §9), `analysis/business-logic-v1.0.md`, `planning/sense-making.md`, `analysis/Manuscript Draft.docx` (Title Page, Approval Sheet)

---

## Slide 2 — Problem (Supported by Approved Sense-Making Findings)

### On-Slide Large Key Points & Graphic
- **Title (`32 pt` Bold):** OJT Logs Are Fragmented, Exposed & AI-Unready
- **Left Visual Graphic:** High-DPI **STEEPLE Priority Chart** (35 verified sources from `sense-making.md`: Legal `4.8/4.4`, Ethical `5.0/4.0`, Tech `5.0/3.6`, Political `4.6/3.6`).
- **Right Visual Key-Point Stack (`28 pt` Stat/Heading + `18 pt` Key Point each):**
  1. **`CHED CMO 104`** — Scattered notes fail mandated hour tracking & reflection scaffolding *(Ryan, 2013; CHED, 2017)*.
  2. **`PNAS 2025`** — Unguarded AI harms learning; biased detectors misflag non-native writers *(Bastani et al., 2025; Liang et al., 2023)*.
  3. **`RA 10173 · 5/5`** — Student logs need consent, access control & erasure *(NPC 2023-06 / 2024-04; RA 8293)*.
  4. **`33% Broadband`** — PH internet costs `~11%` of income; heavy tools exclude interns *(World Bank, 2024)*.
- **Footnote (`11 pt`):** `Sources: planning/sense-making.md (35 sources), business-logic-v1.1-proposed.md (§1). Flagged gap: Primary student survey pending execution (planning/validation-protocol.md).`

---

## Slide 3 — Solution (MVP Features from Requirements & Use Cases)

### On-Slide Large Key Points & Software Mockup
- **Title (`32 pt` Bold):** One Student-First PWA Built for Auditable Proof
- **Left Visual (60% width):** **Spec-Based OJT Chronicle PWA UI Mockup** (high-DPI rendered app frame clearly badged `Spec-Based MVP UI Mockup · Pre-Code`) illustrating the live student workflow:
  - Chronological Daily Log & Rendered Hours Progress Bar (`240 / 486 hrs`)
  - Private Evidence Upload Panel (`RA 10173 Confidentiality Acknowledged · EXIF Stripped`)
  - Side-by-Side **Immutable Original** vs. **Opt-In `gpt-4o-mini` Clarity Suggestion** (`Accept` / `Discard`)
  - One-Click **Browser DOCX Export** button
- **Right Large Key Points (`24 pt` Heading + `18 pt` Body):**
  - **Daily Logs & Hours** — Chronological timeline & progress (`UR1–UR4`)
  - **Private Evidence** — RLS storage, EXIF strip & privacy gate (`UR5`)
  - **Guarded AI Lock** — DB-immutable original + `20/day` consent (`UR6–UR7`)
  - **DOCX & GCash** — Client `.docx` + PayMongo checkout (`UR8–UR9`)
- **Footnote (`10.5 pt`):** `Sources: business-requirements.md (16 FRs), use-case-model.md (27 UCs), v1.0.0.sql + v1.0.1.sql, 01_ARCHITECTURE.md (Cloudflare Pages, Resend, gpt-4o-mini). Deferred: Android, HEI portals, offline sync. Flagged gap: Spec mockup only; runtime code & tests pending.`

---

## Slide 4 — Market Opportunity (Verified Public & Approved Evidence)

### On-Slide Large Key Points & Graphics
- **Title (`32 pt` Bold):** 5.1M PH Students & 14×–25× Price Advantage
- **Left Visual Graphic:** **Philippine Higher-Ed TAM / SAM / SOM Funnel** (`planning/market-analysis.md`):
  - **TAM:** `~5.1M` PH students across `2,334` HEIs/campuses *(CHED HEMIS)*
  - **SAM:** `~1.0M` annual OJT cohort *(derived ~20% senior share)*
  - **SOM (Y10 Plan):** `1,700` Pro/mo + `2,200` Packs/yr + `12` HEIs (`<0.2%` of SAM)
- **Right Visual Graphic + Key Points:**
  - **Price Comparison Bar Chart (Monthly PH Student Cost):** `Grammarly Pro (~PHP 700–1,750)` & `ChatGPT Plus (PHP 999–1,100)` vs. **`Eclipse Student Pro (PHP 69/mo)`**
  - **2 Large Key Points (`24 pt` Heading / `18 pt` Body):**
    - **`40%` Faster Writing** — GenAI lifts quality `+18%`; PH faculty favor ethical protocols *(Noy & Zhang, 2023; Tudy et al., 2025)*.
    - **Built for PH Access** — Mobile-first PWA + GCash/Maya fits `33%` fixed broadband reality *(World Bank, 2024)*.
- **Footnote (`10.5 pt`):** `Sources: planning/market-analysis.md (CHED, OpenAI/Grammarly/Symplicity public data), planning/sense-making.md, feasibility-analysis.md. Flagged gap: Student WTP survey, conversion rate & waitlist pending execution (validation-protocol.md).`

---

## Slide 5 — Business Model (Feasibility Analysis & Risk Mitigation)

### On-Slide Large Key Points & Chart
- **Title (`32 pt` Bold):** Lean Student Pricing, 90% Margin & Gated Scale
- **Top Strip — 3 Pricing & Margin Tiles (`26 pt` Heading / `18 pt` Body):**
  - **`PHP 69/mo`** — Student Pro (`89.7%` margin on `gpt-4o-mini`)
  - **`PHP 99`** — One-time DOCX + 100 AI Pack (`91.1%` margin)
  - **`PHP 36K/yr`** — HEI Dept Portal (`Y5–10` expansion)
- **Bottom Left Visual Graphic:** **10-Year Cumulative Cash Flow Resilience Chart (`Y0–Y10`)** comparing:
  - **Baseline 2-Founder Default:** `+PHP 148.7K` NPV, Payback `Y9` (Y4 salary dip)
  - **Mitigation A (Conventional Tech Staged Pay):** **`+PHP 1.26M` NPV, Payback `Y6`**
  - **Mitigation B (Solo Tech Lead Launch):** **`+PHP 3.05M` NPV, Payback `Y4`** (survives `38.4%` adoption drop)
- **Bottom Right Large Key Points (`24 pt` Heading / `18 pt` Body):**
  - **Low Entry Cost:** `PHP 41,330` Year 0 upfront; remote-first, zero rent.
  - **Sensitivity Fix:** Gate Y4 salaries (`PHP 1.44M/yr`) on `1.5×` MRR to prevent `-25%` adoption cliff (`-PHP 1.84M`).
- **Footnote (`10.5 pt`):** `Sources: planning/feasibility-analysis.md (5% growth, 10% discount), analysis/monetization-and-unit-economics.md, planning/financial-risk-mitigation.md. Flagged gap: Pre-launch model only; zero actual revenue, CAC, or churn measured yet.`

---

## Slide 6 — Team (Documented Roles & Release Governance)

### On-Slide Large Key Points & Governance Graphic
- **Title (`32 pt` Bold):** Solo Spec Execution & Gated Release Discipline
- **Top Visual Graphic:** **4-Stage Delivery & Governance Pipeline** (`Proposal: Solo` → `main: Unit & pgTAP` → `beta: QA System` → `release: a/b/rc → Prod`)
- **Bottom 2 Large Cards (`26 pt` Heading / `18 pt` Body):**
  - **Current Delivery (Team Noecier):**
    - **Jebron R. Ortula** (BSCS, VSU) — Unified specs, schema `v1.0.0–1.0.1`, 192 UFP sizing & planned full-stack build.
    - **Mr. Rodney M. Maniego Jr.** — Project Adviser & technical review.
  - **Disciplined Commercial Scale:**
    - **Solo Tech Lead** or **MRR-Gated 2-Founder** (`Tech + Biz Lead`); no early dev hires (`+1 dev` turns baseline NPV `-PHP 1.24M`).
    - Outsource non-dev only: UI/logo, RA 10173 legal, bookkeeping.
- **Footnote (`10.5 pt`):** `Sources: Manuscript Draft.docx (§3.5–3.6, §7.1–7.2.1), feasibility-analysis.md, financial-risk-mitigation.md, git-guidelines.md. Flagged gap: Business Lead co-founder, proponent portfolio/velocity & individual QA/testers not yet assigned.`

---

## Slide 7 — Call to Action

### On-Slide Large Key Points & Roadmap Graphic
- **Title (`34 pt` Bold):** Approve Blueprint, Ship MVP & Validate Campus Demand
- **Top Visual Graphic:** **3-Phase Milestone Bar** (`gantt-chart-ortula.png`, `192 UFP / 768 h`):
  - `W1–W8 DONE` (Specs & Schema) → `W9–W16 BUILD` (BECL + WECL) → `W17–W20 GATE` (QA & Release)
- **Middle 3 Large Action Blocks (`24 pt` Heading / `18 pt` Body):**
  1. **Approve MVP Build** — Start `v1.0.0` + `v1.0.1` backend & React PWA on locked stack.
  2. **Pass 4 Release Gates** — `100%` FR 1.1–9.2 pass, zero leaks, immutable text, zero blockers.
  3. **Run Pilot & Fund Y0** — Run 30-student WTP survey & cover `PHP 41,330` Year 0 setup.
- **Bottom Contact Line (`20 pt` Bold / `18 pt` Body):**
  - **Team Noecier · Jebron R. Ortula · Visayas State University** *(Adviser: Mr. Rodney M. Maniego Jr.)*
- **Footnote (`11 pt`):** `Sources: gantt-chart-ortula.png, Manuscript Draft.docx (§8.3), validation-protocol.md, feasibility-analysis.md. Flagged gap: Direct contact email/repo URL, signed pilot MOU & formal funding terms pending confirmation.`

---

## Updated Artifact Traceability Matrix

| Slide | Supporting Artifacts in `eclipse-specs/` |
|---|---|
| **1** | `analysis/business-logic-v1.1-proposed.md`, `analysis/business-logic-v1.0.md`, `planning/sense-making.md`, `analysis/Manuscript Draft.docx` |
| **2** | `planning/sense-making.md`, `analysis/business-logic-v1.1-proposed.md`, `planning/validation-protocol.md`, `analysis/Manuscript Draft.docx` |
| **3** | `analysis/business-requirements.md`, `analysis/use-case-model.md`, `design/db-schema/v1.0.0.sql`, `design/db-schema/v1.0.1.sql`, `development/skills/01_ARCHITECTURE.md`, `07_DATABASE.md`, `08_API.md`, `15_KNOWN_LIMITATIONS.md` |
| **4** | `planning/market-analysis.md`, `planning/sense-making.md`, `planning/feasibility-analysis.md`, `planning/validation-protocol.md` |
| **5** | `planning/feasibility-analysis.md`, `analysis/monetization-and-unit-economics.md`, `planning/financial-risk-mitigation.md`, `planning/LT3-Procedure3-FeasibilityAnalysis.md` |
| **6** | `analysis/Manuscript Draft.docx`, `analysis/gantt-chart-ortula.png`, `planning/feasibility-analysis.md`, `planning/financial-risk-mitigation.md`, `development/git-guidelines.md` |
| **7** | `analysis/gantt-chart-ortula.png`, `analysis/Manuscript Draft.docx`, `planning/validation-protocol.md`, `planning/feasibility-analysis.md`, `development/skills/01_ARCHITECTURE.md` |

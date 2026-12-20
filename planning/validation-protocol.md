# Primary Validation Protocol & Campus Pilot Toolkit

> **Project:** Eclipse / OJT Chronicle (`ECL`)
> **Team:** Noecier
> **Purpose:** Closes Gaps `G-03` (primary user research), `G-08` (willingness-to-pay & conversion validation), and `G-14` (pilot partner MOU template), and directly mitigates Critical Sensitivities `S-01` (adoption volume) and `S-02` (pricing power) **before** committing Year 0 commercial spending (`PHP 41,330`).
> **Status:** Ready-to-execute validation protocol (no field responses collected yet; never fabricate survey results).

---

## 1. Validation Goals & Go / Pivot Decision Thresholds

Because `-25%` adoption volume swings 10-year baseline NPV by `-PHP 1.99M` (`S-01`) and `-20%` lower prices swings NPV to `-PHP 1.44M` (`S-02`), the team must validate real student demand before spending Year 0 registration/legal funds:

| Validation Gate | Minimum Sample | Target "Go" Threshold | Action If Below Threshold |
|---|---:|---|---|
| **Pain-Point Validation (`G-03`)** | `n ≥ 30` current/recent PH OJT students (VSU + 1–2 partner HEIs) | `≥ 70%` report spending `≥ 3 hours` compiling final OJT reports from scattered logs/screenshots | Refine core workflow pain emphasis before building billing features |
| **Willingness-to-Pay (`G-08`, `S-02`)** | `n ≥ 30` respondents (Gabor-Granger price check) | `≥ 35%` indicate willingness to pay `PHP 69/mo` OR `PHP 99` one-time via GCash/Maya | Adjust tier packaging (e.g., semester bundle) or rely on `PHP 99` pack as primary conversion |
| **Pre-Launch Waitlist (`S-01`)** | Campus landing page / Google Form | `≥ 100` verified student emails before commercial launch | Delay Year 0 business permit outlay; keep on free tier until demand clears `100` sign-ups |
| **Beta Pilot Retention (`G-04`)** | `n ≥ 20` active OJT interns over 4 weeks | `≥ 50%` log ≥3 days/week and complete ≥1 browser DOCX export | Fix UX friction before enabling paid PayMongo checkout |

---

## 2. Student OJT Documentation & Willingness-to-Pay Survey (10 Questions)

*Compliance note: Collect anonymously or with explicit RA 10173 informed consent notice; store no sensitive employer screenshots during pre-launch survey.*

1. **Program & OJT Status:** Degree program, year level, and whether you are currently taking or have completed OJT/practicum.
2. **Current Documentation Tools (Multi-select):** Google Docs, MS Word, Excel/Sheets, Messenger/chat-to-self, phone gallery, Notion, university portal, paper logbook.
3. **Fragmentation Friction (1–5 Likert):** *"Keeping my daily OJT tasks, hours rendered, and screenshots organized in one place is frustrating."*
4. **End-of-Term Report Effort:** Approximately how many hours did you (or do you expect to) spend compiling your final OJT narrative report / accomplishment manuscript? (`<2h`, `2–5h`, `6–10h`, `11–20h`, `>20h`).
5. **AI Writing Usage:** Do you use ChatGPT, Grammarly, or similar AI tools to polish OJT logs/reflections? (`Never`, `Occasionally for grammar`, `Frequently`, `Every entry`).
6. **Authorship & Detector Concern (1–5 Likert):** *"I worry about being unfairly flagged by AI detectors or losing proof that my OJT reflections are my own original work."*
7. **Connectivity & Device:** Primary device used to log OJT activities (`Android phone`, `iPhone`, `Laptop`, `Shared/lab PC`) and primary connection (`Mobile prepaid data`, `Home fiber`, `Campus/office Wi-Fi`).
8. **Feature Priority Ranking:** Rank top 3 must-have features: Daily hours tracker, Private screenshot organizer, Guarded AI grammar/clarity helper with original text lock, One-click DOCX report export.
9. **Gabor-Granger Pricing Check (`S-02`):**
   - Would you pay **`PHP 69/month`** via GCash/Maya during your OJT term for unlimited AI clarity review, full screenshot storage, and unlimited DOCX report exports? (`Definitely`, `Probably`, `Unsure`, `No`).
   - Would you pay a **one-time `PHP 99`** at the end of your OJT term to unlock 100 AI clarity credits and final DOCX report export? (`Definitely`, `Probably`, `Unsure`, `No`).
10. **Optional Beta Waitlist Opt-In:** Enter email (optional, separate consent checkbox) to join the free VSU / campus OJT Chronicle beta cohort.

---

## 3. One-Page Campus Pilot Endorsement / MOU Outline (Closes Gap `G-14`)

- **Parties:** Team Noecier (Proponent: Jebron R. Ortula; Adviser: Mr. Rodney M. Maniego Jr., DCST, Visayas State University) and `[Partner Department / OJT Coordinator]`.
- **Pilot Scope:** Free 4-to-8 week beta access to Eclipse (OJT Chronicle) PWA for `[20–50]` participating OJT students during `[Academic Term]`.
- **Data Privacy & Confidentiality Safeguards (RA 10173 / NPC):**
  - Strictly opt-in student accounts with explicit privacy & AI processing consent.
  - Mandatory workplace confidentiality acknowledgement prior to screenshot upload; client-side EXIF stripping; private per-user Supabase Storage (`auth.uid()` RLS).
  - Full student right to permanent account and file erasure (`delete-account`) at any time.
- **No Commercial Obligation:** Zero cost to the department or students during beta; anonymized aggregate feedback used solely to validate usability, DOCX export quality, and willingness-to-pay.
- **Success Metrics Reported Back to Coordinator:** Weekly active logging rate, DOCX export completion rate, system error rate, and student satisfaction score.

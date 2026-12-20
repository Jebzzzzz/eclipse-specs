# 15 — Known Limitations

**Purpose:** This document captures current gaps, deferred capabilities, and architectural constraints likely to surprise a contributor or reviewer.

**Confidence note:** Verified against the workspace on 2026-12-21.

## Ranked limitations

1. **No application code committed yet:** `eclipse-api`, `eclipse-web`, and `eclipse-android` currently contain only `AGENTS.md`. Executable migrations, Edge Functions, React PWA source, and tests are not yet implemented.
2. **Offline sync is deferred, though the schema prepares for it:** `v1.0.0.sql` and `v1.0.1.sql` use offline-first UUID/soft-delete conventions (`design/db-design-choices.md`), but the MVP web app is online-first with PWA app-shell caching only. Offline drafts and upload queues are a later phase.
3. **No DB-level `ON DELETE CASCADE` on domain tables:** By design (`design/db-design-choices.md`), domain tables omit `REFERENCES`. Edge Functions (`delete-attachment`, `delete-entry`, `delete-account`) must explicitly delete child rows, and reads must tolerate missing optional parents.
4. **Images only for MVP evidence:** `v1.0.0.sql` and `evidence` Storage bucket restrict uploads to `image/jpeg`, `image/png`, and `image/webp` (5 MB max). PDFs and other document types are not supported in the MVP.
5. **Post-MVP portals and manuscript builder deferred:** Supervisor, Faculty Reviewer, and HEI Department portals (projected for Y5–10) and the Manuscript section builder remain deferred; baseline Admin role management (UR2) and Student Billing (UR9) are now specified in `v1.0.1.sql`.
6. **Primary field validation & commercial actuals pending:** Operational defaults (Cloudflare Pages, Resend SMTP, OpenAI `gpt-4o-mini`, Team Noecier OAuth, Proprietary license) are now recorded in `01_ARCHITECTURE.md`, but live student survey/WTP results (`planning/validation-protocol.md`), live revenue, named `Business Lead`, and named QA/independent testers remain pending.

## Redesign / future-phase candidates

- Implement `eclipse-api` migrations (from `v1.0.0.sql` + `v1.0.1.sql`), Edge Functions, and pgTAP tests first, then generate `database.types.ts` for `eclipse-web`.
- Add later-phase manuscript tables (`manuscript_sections`, `manuscript_section_entries`, `work_entries.approved_for_manuscript`) via forward migrations (`v1.0.2+`).
- Add a periodic Storage orphan-reconciliation job if partial failures occur during uploads or deletions.

# Business Requirements

TITLE: Development of a Web-Based Internship Documentation and Report Preparation System using React and Supabase for On-the-Job Training Students
TEAM: Noecier

## Requirements

```
# Requirements Determination

## User Requirements
1. The users can sign up, sign in, and sign out securely using email and password or Google Sign-In.
1.1. Users will be able to verify their email address, reset a forgotten password, and permanently delete their own account and stored records.
2. Administrators will be able to manage user accounts and their roles.
3. The users can set up and update their personal profile and on-the-job training placement details.
4. The users can record, edit, view, archive, and permanently delete daily internship activity logs and rendered work hours.
4.1. The app will display activity entries in chronological order and track rendered hours against required internship hours.
5. The users can upload, caption, preview, and remove image screenshots as supporting evidence for individual activity entries in private access-controlled storage.
5.1. The app will require users to acknowledge a workplace confidentiality and data privacy notice before uploading evidence.
6. The users can write original activity descriptions and reflections while preserving immutable original text and timestamped revision history.
6.1. Users will be able to review prior revisions and recover an earlier version without overwriting their original entry.
7. The users can request AI-assisted grammar and clarity improvements for their own written activity descriptions without replacing original authorship.
7.1. The app will require explicit user consent for AI processing, enforce fair daily usage limits, display AI suggestions alongside original text, and require explicit user acceptance or rejection while logging revision provenance.
8. The users can export a report-ready DOCX summary containing their profile, rendered hours summary, chronological activity entries, and captioned evidence figures.
9. The users can purchase a paid subscription plan or a one-time report export and AI enhancement upgrade pack through supported local payment channels.
9.1. Users will be able to view their active plan status, payment history, and renew or cancel their subscription.
---
-1. The web application will provide a responsive, mobile-first interface with a consistent look and feel across desktop, tablet, and mobile screens.
-2. The app will present clear loading, empty, success, and error states with low-friction daily logging suited for intermittent or high-cost mobile data connections.
-3. The app will enforce server-side access control, encryption in transit and at rest, audit logging, and data privacy safeguards aligned with applicable privacy regulations.
-4. The app will support installable Progressive Web App behavior with app-shell caching and client-side image compression before upload.
-5. The system will provide online help, onboarding guidance, and ethical AI literacy tips for internship documentation.
-6. Academic supervisors and faculty reviewers will be able to view assigned student entries, leave review comments, verify rendered hours, and track practicum compliance.
-7. Higher education institution departments will be able to subscribe to an institutional portal with dedicated onboarding and standardized report template setup.
-8. Administrators and faculty will be able to generate institutional compliance reports, monitor cohort progress, and view operational analytics dashboards.
-9. The users will be able to organize activity entries into structured academic manuscript sections and draft full internship manuscripts.
-10. The users will be able to attach non-image supporting documents such as PDF files to activity entries.
-11. The users will be able to draft activity logs and queue evidence uploads offline with automatic synchronization when connectivity returns.
-12. The users will be able to access the documentation platform through a native Android mobile application.
-13. The users will be able to collaborate with reviewers or peers through real-time collaborative editing and external third-party platform integrations.
-14. Unauthenticated guests will be able to view public informational pages without accessing private student records.

## Functional Requirements
1. Account Authentication: The system shall allow the users to register, sign in, and sign out securely using email and password or Google Sign-In.
1.1. Email Verification and Password Recovery: The system shall allow the users to verify their email address and reset a forgotten password.
1.1. Permanent Account Deletion: The system shall allow the users to permanently erase their account, activity records, revision history, and stored evidence files.
2. Account and Role Management: The system shall allow the administrators to add, edit, deactivate, and assign roles to user accounts.
3. Profile and Placement Setup: The system shall allow the users to create and update their personal profile, timezone, and internship placement details including required hours.
4. Daily Activity Logging: The system shall allow the users to create, edit, categorize, archive, and permanently delete daily internship activity logs and rendered work hours.
4.1. Activity Timeline and Hours Progress: The system shall allow the users to view internship entries chronologically and compare total rendered hours against required hours.
5. Evidence Screenshot Management: The system shall allow the users to upload JPEG, PNG, or WebP screenshots with optional figure captions, preview them, and remove attachments from private storage.
5.1. Upload Confidentiality Acknowledgement: The system shall allow the users to review and acknowledge a workplace confidentiality and privacy notice prior to uploading evidence.
6. Immutable Original Writing: The system shall allow the users to write original activity descriptions and reflections that are stored permanently without silent overwriting.
6.1. Revision History and Version Recovery: The system shall allow the users to inspect timestamped revision records and restore a prior user-authored version.
7. AI Grammar and Clarity Assistance: The system shall allow the users to request grammar and clarity suggestions based on their own saved activity descriptions.
7.1. AI Consent and Provenance Review: The system shall allow the users to grant or withdraw AI processing consent, compare AI suggestions against original text, and explicitly accept or discard each suggestion within daily usage limits.
8. Browser DOCX Report Export: The system shall allow the users to generate and download a report-ready DOCX summary containing their profile, hours summary, chronological entries, and captioned figures.
9. Subscription and Upgrade Checkout: The system shall allow the users to purchase a paid subscription plan or a one-time report export and AI enhancement upgrade pack using supported local payment channels.
9.1. Billing and Subscription Management: The system shall allow the users to view their current plan entitlement, review payment receipts, and renew or cancel their subscription.
```

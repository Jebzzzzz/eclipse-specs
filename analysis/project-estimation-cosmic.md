# Project Estimation (COSMIC)

TITLE: Development of a Web-Based Internship Documentation and Report Preparation System using React and Supabase for On-the-Job Training Students
TEAM: Noecier

## Estimate

```
# Project Estimation (Target)
OJT Chronicle

## Data List
Data Group
User Accounts
Student Profiles
Internship Placements
Activity Logs
Evidence Attachments
Entry Revisions
AI Usage Logs
Subscriptions
Payment Receipts
Google Identity Profiles
Payment Gateway Transactions

## Process List
Process,Functional Process,Layer,Trigger,User
Authenticate user,Register user account,Back-end,Student submits registration form,OJT Student
Authenticate user,Sign in with email and password,Back-end,Student submits email and password,OJT Student
Authenticate user,Sign in with Google,Back-end,Student initiates Google Sign-In,OJT Student
Authenticate user,Sign out user,Back-end,Student requests to sign out,OJT Student
Authenticate user: Verify email address,Verify email address,Back-end,Student opens email verification link,OJT Student
Authenticate user: Reset password,Request password reset,Back-end,Student submits email for password reset,OJT Student
Authenticate user: Reset password,Confirm password reset,Back-end,Student submits reset token and new password,OJT Student
Authenticate user: Delete account permanently,Delete account permanently,Back-end,Student confirms permanent account deletion,OJT Student
Manage user accounts,List user accounts,Back-end,Administrator opens user management console,Administrator
Manage user accounts,Add user account,Back-end,Administrator submits new user account details,Administrator
Manage user accounts,Edit user account,Back-end,Administrator submits updated user account details,Administrator
Manage user accounts: Assign user roles,Assign user roles,Back-end,Administrator submits role change for a user account,Administrator
Manage user accounts: Deactivate user account,Deactivate user account,Back-end,Administrator confirms deactivation of a user account,Administrator
Manage student profile,View student profile,Back-end,Student opens profile settings page,OJT Student
Manage student profile,Create student profile,Back-end,Student submits initial personal profile details,OJT Student
Manage student profile,Update student profile,Back-end,Student saves updated personal profile details,OJT Student
Manage student profile: Set internship placement details,View internship placement details,Back-end,Student opens internship placement form,OJT Student
Manage student profile: Set internship placement details,Save internship placement details,Back-end,Student submits internship placement details,OJT Student
Manage daily activity logs,Create activity log,Back-end,Student submits a new daily activity entry,OJT Student
Manage daily activity logs,View activity log,Back-end,Student selects an activity entry to view,OJT Student
Manage daily activity logs,Edit activity log,Back-end,Student saves changes to an existing activity entry,OJT Student
Manage daily activity logs: View activity timeline and hours,View activity timeline and hours,Back-end,Student opens activity timeline,OJT Student
Manage daily activity logs: Archive or delete activity entry,Archive activity entry,Back-end,Student selects archive on an activity entry,OJT Student
Manage daily activity logs: Archive or delete activity entry,Delete activity entry permanently,Back-end,Student confirms permanent deletion of an activity entry,OJT Student
Manage evidence screenshots,Upload evidence screenshot,Back-end,Student submits a screenshot image and optional caption,OJT Student
Manage evidence screenshots,Preview evidence screenshot,Back-end,Student selects an uploaded screenshot to preview,OJT Student
Manage evidence screenshots: Acknowledge confidentiality notice,Acknowledge confidentiality notice,Back-end,Student confirms workplace confidentiality notice,OJT Student
Manage evidence screenshots: Remove evidence attachment,Remove evidence attachment,Back-end,Student confirms removal of an evidence screenshot,OJT Student
Write original reflections,Load reflection editor,Back-end,Student opens reflection editor on an activity entry,OJT Student
Write original reflections,Save original reflection,Back-end,Student submits original reflection text,OJT Student
Write original reflections: Preserve immutable original text,Preserve immutable original text,Back-end,Student saves an edit to an activity reflection,OJT Student
Write original reflections: Recover prior revision,Inspect revision history,Back-end,Student opens revision history for an activity entry,OJT Student
Write original reflections: Recover prior revision,Restore prior revision,Back-end,Student selects a prior user-authored revision to restore,OJT Student
Request AI writing assistance,Request AI writing assistance,Back-end,Student requests AI grammar and clarity enhancement,OJT Student
Request AI writing assistance: Manage AI processing consent,Grant AI processing consent,Back-end,Student grants AI processing consent,OJT Student
Request AI writing assistance: Manage AI processing consent,Withdraw AI processing consent,Back-end,Student withdraws AI processing consent,OJT Student
Request AI writing assistance: Review and decide AI suggestion,Compare AI suggestion with original,Back-end,Student opens pending AI suggestion for review,OJT Student
Request AI writing assistance: Review and decide AI suggestion,Accept AI suggestion,Back-end,Student explicitly accepts an AI suggestion,OJT Student
Request AI writing assistance: Review and decide AI suggestion,Discard AI suggestion,Back-end,Student explicitly discards an AI suggestion,OJT Student
Export DOCX internship report,Export DOCX internship report,Front-end (Web),Student initiates DOCX report export,OJT Student
Export DOCX internship report: Compile entries and captioned figures,Compile entries and captioned figures,Front-end (Web),Student selects activity entries for report compilation,OJT Student
Manage subscription and upgrades,Access billing overview,Back-end,Student opens billing and upgrades page,OJT Student
Manage subscription and upgrades: Purchase plan or upgrade pack,Initiate checkout session,Back-end,Student selects a plan or upgrade pack to purchase,OJT Student
Manage subscription and upgrades: Purchase plan or upgrade pack,Confirm payment settlement,Back-end,Payment Gateway sends payment settlement confirmation,Payment Gateway
Manage subscription and upgrades: View plan status and payment history,View active plan status,Back-end,Student requests current plan entitlement status,OJT Student
Manage subscription and upgrades: View plan status and payment history,View payment history,Back-end,Student requests payment receipts history,OJT Student
Manage subscription and upgrades: Renew or cancel subscription,Renew subscription,Back-end,Student requests subscription renewal,OJT Student
Manage subscription and upgrades: Renew or cancel subscription,Cancel subscription,Back-end,Student confirms subscription cancellation,OJT Student

## Movement List
Process,Functional Process,Movement,Data Group
Authenticate user,Register user account,Entry,User Accounts
Authenticate user,Register user account,Read,User Accounts
Authenticate user,Register user account,Write,User Accounts
Authenticate user,Register user account,Write,Student Profiles
Authenticate user,Register user account,Exit,User Accounts
Authenticate user,Sign in with email and password,Entry,User Accounts
Authenticate user,Sign in with email and password,Read,User Accounts
Authenticate user,Sign in with email and password,Write,User Accounts
Authenticate user,Sign in with email and password,Exit,User Accounts
Authenticate user,Sign in with Google,Entry,Google Identity Profiles
Authenticate user,Sign in with Google,Read,User Accounts
Authenticate user,Sign in with Google,Write,User Accounts
Authenticate user,Sign in with Google,Write,Student Profiles
Authenticate user,Sign in with Google,Exit,User Accounts
Authenticate user,Sign out user,Entry,User Accounts
Authenticate user,Sign out user,Write,User Accounts
Authenticate user,Sign out user,Exit,User Accounts
Authenticate user: Verify email address,Verify email address,Entry,User Accounts
Authenticate user: Verify email address,Verify email address,Read,User Accounts
Authenticate user: Verify email address,Verify email address,Write,User Accounts
Authenticate user: Verify email address,Verify email address,Exit,User Accounts
Authenticate user: Reset password,Request password reset,Entry,User Accounts
Authenticate user: Reset password,Request password reset,Read,User Accounts
Authenticate user: Reset password,Request password reset,Write,User Accounts
Authenticate user: Reset password,Request password reset,Exit,User Accounts
Authenticate user: Reset password,Confirm password reset,Entry,User Accounts
Authenticate user: Reset password,Confirm password reset,Read,User Accounts
Authenticate user: Reset password,Confirm password reset,Write,User Accounts
Authenticate user: Reset password,Confirm password reset,Exit,User Accounts
Authenticate user: Delete account permanently,Delete account permanently,Entry,User Accounts
Authenticate user: Delete account permanently,Delete account permanently,Read,User Accounts
Authenticate user: Delete account permanently,Delete account permanently,Read,Evidence Attachments
Authenticate user: Delete account permanently,Delete account permanently,Write,Evidence Attachments
Authenticate user: Delete account permanently,Delete account permanently,Write,AI Usage Logs
Authenticate user: Delete account permanently,Delete account permanently,Write,Entry Revisions
Authenticate user: Delete account permanently,Delete account permanently,Write,Activity Logs
Authenticate user: Delete account permanently,Delete account permanently,Write,Internship Placements
Authenticate user: Delete account permanently,Delete account permanently,Write,Subscriptions
Authenticate user: Delete account permanently,Delete account permanently,Write,Student Profiles
Authenticate user: Delete account permanently,Delete account permanently,Write,User Accounts
Authenticate user: Delete account permanently,Delete account permanently,Exit,User Accounts
Manage user accounts,List user accounts,Entry,User Accounts
Manage user accounts,List user accounts,Read,User Accounts
Manage user accounts,List user accounts,Exit,User Accounts
Manage user accounts,Add user account,Entry,User Accounts
Manage user accounts,Add user account,Read,User Accounts
Manage user accounts,Add user account,Write,User Accounts
Manage user accounts,Add user account,Exit,User Accounts
Manage user accounts,Edit user account,Entry,User Accounts
Manage user accounts,Edit user account,Read,User Accounts
Manage user accounts,Edit user account,Write,User Accounts
Manage user accounts,Edit user account,Exit,User Accounts
Manage user accounts: Assign user roles,Assign user roles,Entry,User Accounts
Manage user accounts: Assign user roles,Assign user roles,Read,User Accounts
Manage user accounts: Assign user roles,Assign user roles,Write,User Accounts
Manage user accounts: Assign user roles,Assign user roles,Exit,User Accounts
Manage user accounts: Deactivate user account,Deactivate user account,Entry,User Accounts
Manage user accounts: Deactivate user account,Deactivate user account,Read,User Accounts
Manage user accounts: Deactivate user account,Deactivate user account,Write,User Accounts
Manage user accounts: Deactivate user account,Deactivate user account,Exit,User Accounts
Manage student profile,View student profile,Entry,Student Profiles
Manage student profile,View student profile,Read,Student Profiles
Manage student profile,View student profile,Exit,Student Profiles
Manage student profile,Create student profile,Entry,Student Profiles
Manage student profile,Create student profile,Read,User Accounts
Manage student profile,Create student profile,Write,Student Profiles
Manage student profile,Create student profile,Exit,Student Profiles
Manage student profile,Update student profile,Entry,Student Profiles
Manage student profile,Update student profile,Read,Student Profiles
Manage student profile,Update student profile,Write,Student Profiles
Manage student profile,Update student profile,Exit,Student Profiles
Manage student profile: Set internship placement details,View internship placement details,Entry,Internship Placements
Manage student profile: Set internship placement details,View internship placement details,Read,Internship Placements
Manage student profile: Set internship placement details,View internship placement details,Exit,Internship Placements
Manage student profile: Set internship placement details,Save internship placement details,Entry,Internship Placements
Manage student profile: Set internship placement details,Save internship placement details,Read,Student Profiles
Manage student profile: Set internship placement details,Save internship placement details,Read,Internship Placements
Manage student profile: Set internship placement details,Save internship placement details,Write,Internship Placements
Manage student profile: Set internship placement details,Save internship placement details,Exit,Internship Placements
Manage daily activity logs,Create activity log,Entry,Activity Logs
Manage daily activity logs,Create activity log,Read,Internship Placements
Manage daily activity logs,Create activity log,Write,Activity Logs
Manage daily activity logs,Create activity log,Exit,Activity Logs
Manage daily activity logs,View activity log,Entry,Activity Logs
Manage daily activity logs,View activity log,Read,Activity Logs
Manage daily activity logs,View activity log,Exit,Activity Logs
Manage daily activity logs,Edit activity log,Entry,Activity Logs
Manage daily activity logs,Edit activity log,Read,Activity Logs
Manage daily activity logs,Edit activity log,Write,Activity Logs
Manage daily activity logs,Edit activity log,Exit,Activity Logs
Manage daily activity logs: View activity timeline and hours,View activity timeline and hours,Entry,Activity Logs
Manage daily activity logs: View activity timeline and hours,View activity timeline and hours,Read,Activity Logs
Manage daily activity logs: View activity timeline and hours,View activity timeline and hours,Read,Internship Placements
Manage daily activity logs: View activity timeline and hours,View activity timeline and hours,Exit,Activity Logs
Manage daily activity logs: View activity timeline and hours,View activity timeline and hours,Exit,Internship Placements
Manage daily activity logs: Archive or delete activity entry,Archive activity entry,Entry,Activity Logs
Manage daily activity logs: Archive or delete activity entry,Archive activity entry,Read,Activity Logs
Manage daily activity logs: Archive or delete activity entry,Archive activity entry,Write,Activity Logs
Manage daily activity logs: Archive or delete activity entry,Archive activity entry,Exit,Activity Logs
Manage daily activity logs: Archive or delete activity entry,Delete activity entry permanently,Entry,Activity Logs
Manage daily activity logs: Archive or delete activity entry,Delete activity entry permanently,Read,Activity Logs
Manage daily activity logs: Archive or delete activity entry,Delete activity entry permanently,Read,Evidence Attachments
Manage daily activity logs: Archive or delete activity entry,Delete activity entry permanently,Write,Evidence Attachments
Manage daily activity logs: Archive or delete activity entry,Delete activity entry permanently,Write,Entry Revisions
Manage daily activity logs: Archive or delete activity entry,Delete activity entry permanently,Write,Activity Logs
Manage daily activity logs: Archive or delete activity entry,Delete activity entry permanently,Exit,Activity Logs
Manage evidence screenshots,Upload evidence screenshot,Entry,Evidence Attachments
Manage evidence screenshots,Upload evidence screenshot,Read,Student Profiles
Manage evidence screenshots,Upload evidence screenshot,Read,Activity Logs
Manage evidence screenshots,Upload evidence screenshot,Write,Evidence Attachments
Manage evidence screenshots,Upload evidence screenshot,Exit,Evidence Attachments
Manage evidence screenshots,Preview evidence screenshot,Entry,Evidence Attachments
Manage evidence screenshots,Preview evidence screenshot,Read,Evidence Attachments
Manage evidence screenshots,Preview evidence screenshot,Exit,Evidence Attachments
Manage evidence screenshots: Acknowledge confidentiality notice,Acknowledge confidentiality notice,Entry,Student Profiles
Manage evidence screenshots: Acknowledge confidentiality notice,Acknowledge confidentiality notice,Read,Student Profiles
Manage evidence screenshots: Acknowledge confidentiality notice,Acknowledge confidentiality notice,Write,Student Profiles
Manage evidence screenshots: Acknowledge confidentiality notice,Acknowledge confidentiality notice,Exit,Student Profiles
Manage evidence screenshots: Remove evidence attachment,Remove evidence attachment,Entry,Evidence Attachments
Manage evidence screenshots: Remove evidence attachment,Remove evidence attachment,Read,Evidence Attachments
Manage evidence screenshots: Remove evidence attachment,Remove evidence attachment,Write,Evidence Attachments
Manage evidence screenshots: Remove evidence attachment,Remove evidence attachment,Exit,Evidence Attachments
Write original reflections,Load reflection editor,Entry,Activity Logs
Write original reflections,Load reflection editor,Read,Activity Logs
Write original reflections,Load reflection editor,Read,Entry Revisions
Write original reflections,Load reflection editor,Exit,Activity Logs
Write original reflections,Load reflection editor,Exit,Entry Revisions
Write original reflections,Save original reflection,Entry,Entry Revisions
Write original reflections,Save original reflection,Read,Activity Logs
Write original reflections,Save original reflection,Write,Entry Revisions
Write original reflections,Save original reflection,Write,Activity Logs
Write original reflections,Save original reflection,Exit,Entry Revisions
Write original reflections: Preserve immutable original text,Preserve immutable original text,Entry,Entry Revisions
Write original reflections: Preserve immutable original text,Preserve immutable original text,Read,Entry Revisions
Write original reflections: Preserve immutable original text,Preserve immutable original text,Write,Entry Revisions
Write original reflections: Preserve immutable original text,Preserve immutable original text,Exit,Entry Revisions
Write original reflections: Recover prior revision,Inspect revision history,Entry,Entry Revisions
Write original reflections: Recover prior revision,Inspect revision history,Read,Entry Revisions
Write original reflections: Recover prior revision,Inspect revision history,Exit,Entry Revisions
Write original reflections: Recover prior revision,Restore prior revision,Entry,Entry Revisions
Write original reflections: Recover prior revision,Restore prior revision,Read,Entry Revisions
Write original reflections: Recover prior revision,Restore prior revision,Write,Entry Revisions
Write original reflections: Recover prior revision,Restore prior revision,Write,Activity Logs
Write original reflections: Recover prior revision,Restore prior revision,Exit,Entry Revisions
Request AI writing assistance,Request AI writing assistance,Entry,Activity Logs
Request AI writing assistance,Request AI writing assistance,Read,Student Profiles
Request AI writing assistance,Request AI writing assistance,Read,AI Usage Logs
Request AI writing assistance,Request AI writing assistance,Read,Activity Logs
Request AI writing assistance,Request AI writing assistance,Exit,Activity Logs
Request AI writing assistance,Request AI writing assistance,Entry,Entry Revisions
Request AI writing assistance,Request AI writing assistance,Write,Entry Revisions
Request AI writing assistance,Request AI writing assistance,Write,AI Usage Logs
Request AI writing assistance,Request AI writing assistance,Exit,Entry Revisions
Request AI writing assistance: Manage AI processing consent,Grant AI processing consent,Entry,Student Profiles
Request AI writing assistance: Manage AI processing consent,Grant AI processing consent,Read,Student Profiles
Request AI writing assistance: Manage AI processing consent,Grant AI processing consent,Write,Student Profiles
Request AI writing assistance: Manage AI processing consent,Grant AI processing consent,Exit,Student Profiles
Request AI writing assistance: Manage AI processing consent,Withdraw AI processing consent,Entry,Student Profiles
Request AI writing assistance: Manage AI processing consent,Withdraw AI processing consent,Read,Student Profiles
Request AI writing assistance: Manage AI processing consent,Withdraw AI processing consent,Write,Student Profiles
Request AI writing assistance: Manage AI processing consent,Withdraw AI processing consent,Exit,Student Profiles
Request AI writing assistance: Review and decide AI suggestion,Compare AI suggestion with original,Entry,Entry Revisions
Request AI writing assistance: Review and decide AI suggestion,Compare AI suggestion with original,Read,Entry Revisions
Request AI writing assistance: Review and decide AI suggestion,Compare AI suggestion with original,Exit,Entry Revisions
Request AI writing assistance: Review and decide AI suggestion,Accept AI suggestion,Entry,Entry Revisions
Request AI writing assistance: Review and decide AI suggestion,Accept AI suggestion,Read,Entry Revisions
Request AI writing assistance: Review and decide AI suggestion,Accept AI suggestion,Write,Entry Revisions
Request AI writing assistance: Review and decide AI suggestion,Accept AI suggestion,Write,Activity Logs
Request AI writing assistance: Review and decide AI suggestion,Accept AI suggestion,Exit,Entry Revisions
Request AI writing assistance: Review and decide AI suggestion,Discard AI suggestion,Entry,Entry Revisions
Request AI writing assistance: Review and decide AI suggestion,Discard AI suggestion,Read,Entry Revisions
Request AI writing assistance: Review and decide AI suggestion,Discard AI suggestion,Write,Entry Revisions
Request AI writing assistance: Review and decide AI suggestion,Discard AI suggestion,Exit,Entry Revisions
Export DOCX internship report,Export DOCX internship report,Entry,Activity Logs
Export DOCX internship report,Export DOCX internship report,Read,Student Profiles
Export DOCX internship report,Export DOCX internship report,Read,Internship Placements
Export DOCX internship report,Export DOCX internship report,Read,Activity Logs
Export DOCX internship report,Export DOCX internship report,Read,Entry Revisions
Export DOCX internship report,Export DOCX internship report,Read,Evidence Attachments
Export DOCX internship report,Export DOCX internship report,Exit,Student Profiles
Export DOCX internship report,Export DOCX internship report,Exit,Internship Placements
Export DOCX internship report,Export DOCX internship report,Exit,Activity Logs
Export DOCX internship report,Export DOCX internship report,Exit,Entry Revisions
Export DOCX internship report,Export DOCX internship report,Exit,Evidence Attachments
Export DOCX internship report: Compile entries and captioned figures,Compile entries and captioned figures,Entry,Activity Logs
Export DOCX internship report: Compile entries and captioned figures,Compile entries and captioned figures,Read,Activity Logs
Export DOCX internship report: Compile entries and captioned figures,Compile entries and captioned figures,Read,Entry Revisions
Export DOCX internship report: Compile entries and captioned figures,Compile entries and captioned figures,Read,Evidence Attachments
Export DOCX internship report: Compile entries and captioned figures,Compile entries and captioned figures,Exit,Activity Logs
Export DOCX internship report: Compile entries and captioned figures,Compile entries and captioned figures,Exit,Entry Revisions
Export DOCX internship report: Compile entries and captioned figures,Compile entries and captioned figures,Exit,Evidence Attachments
Manage subscription and upgrades,Access billing overview,Entry,Subscriptions
Manage subscription and upgrades,Access billing overview,Read,Subscriptions
Manage subscription and upgrades,Access billing overview,Read,Payment Receipts
Manage subscription and upgrades,Access billing overview,Exit,Subscriptions
Manage subscription and upgrades,Access billing overview,Exit,Payment Receipts
Manage subscription and upgrades: Purchase plan or upgrade pack,Initiate checkout session,Entry,Subscriptions
Manage subscription and upgrades: Purchase plan or upgrade pack,Initiate checkout session,Read,Subscriptions
Manage subscription and upgrades: Purchase plan or upgrade pack,Initiate checkout session,Exit,Payment Gateway Transactions
Manage subscription and upgrades: Purchase plan or upgrade pack,Initiate checkout session,Entry,Payment Gateway Transactions
Manage subscription and upgrades: Purchase plan or upgrade pack,Initiate checkout session,Exit,Subscriptions
Manage subscription and upgrades: Purchase plan or upgrade pack,Confirm payment settlement,Entry,Payment Gateway Transactions
Manage subscription and upgrades: Purchase plan or upgrade pack,Confirm payment settlement,Read,Subscriptions
Manage subscription and upgrades: Purchase plan or upgrade pack,Confirm payment settlement,Write,Subscriptions
Manage subscription and upgrades: Purchase plan or upgrade pack,Confirm payment settlement,Write,Payment Receipts
Manage subscription and upgrades: Purchase plan or upgrade pack,Confirm payment settlement,Exit,Payment Receipts
Manage subscription and upgrades: View plan status and payment history,View active plan status,Entry,Subscriptions
Manage subscription and upgrades: View plan status and payment history,View active plan status,Read,Subscriptions
Manage subscription and upgrades: View plan status and payment history,View active plan status,Exit,Subscriptions
Manage subscription and upgrades: View plan status and payment history,View payment history,Entry,Payment Receipts
Manage subscription and upgrades: View plan status and payment history,View payment history,Read,Payment Receipts
Manage subscription and upgrades: View plan status and payment history,View payment history,Exit,Payment Receipts
Manage subscription and upgrades: Renew or cancel subscription,Renew subscription,Entry,Subscriptions
Manage subscription and upgrades: Renew or cancel subscription,Renew subscription,Read,Subscriptions
Manage subscription and upgrades: Renew or cancel subscription,Renew subscription,Exit,Payment Gateway Transactions
Manage subscription and upgrades: Renew or cancel subscription,Renew subscription,Entry,Payment Gateway Transactions
Manage subscription and upgrades: Renew or cancel subscription,Renew subscription,Write,Subscriptions
Manage subscription and upgrades: Renew or cancel subscription,Renew subscription,Write,Payment Receipts
Manage subscription and upgrades: Renew or cancel subscription,Renew subscription,Exit,Subscriptions
Manage subscription and upgrades: Renew or cancel subscription,Cancel subscription,Entry,Subscriptions
Manage subscription and upgrades: Renew or cancel subscription,Cancel subscription,Read,Subscriptions
Manage subscription and upgrades: Renew or cancel subscription,Cancel subscription,Exit,Payment Gateway Transactions
Manage subscription and upgrades: Renew or cancel subscription,Cancel subscription,Write,Subscriptions
Manage subscription and upgrades: Renew or cancel subscription,Cancel subscription,Exit,Subscriptions
```

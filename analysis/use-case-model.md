# Use Case Model

TITLE: Development of a Web-Based Internship Documentation and Report Preparation System using React and Supabase for On-the-Job Training Students
TEAM: Noecier

## Diagram

```
# Use case diagram

## Use cases
A. Authenticate user: Register, sign in, or sign out using email and password or Google Sign-In
    a. Verify email address
    b. Reset password
    c. Delete account permanently
B. Manage user accounts: Add, edit, deactivate, and assign roles to user accounts
    d. Assign user roles
    e. Deactivate user account
C. Manage student profile: Create and update personal profile and timezone
    f. Set internship placement details
D. Manage daily activity logs: Record, edit, categorize, and track daily activities and work hours
    g. View activity timeline and hours
    h. Archive or delete activity entry
E. Manage evidence screenshots: Upload, caption, and preview JPEG, PNG, or WebP screenshots in private storage
    i. Acknowledge confidentiality notice
    j. Remove evidence attachment
F. Write original reflections: Author original activity descriptions and reflections with timestamped revisions
    k. Preserve immutable original text
    l. Recover prior revision
G. Request AI writing assistance: Request grammar and clarity suggestions for saved user-written descriptions
    m. Manage AI processing consent
    n. Review and decide AI suggestion
H. Export DOCX internship report: Generate a report-ready DOCX summary in the browser
    o. Compile entries and captioned figures
I. Manage subscription and upgrades: Access plan status and purchase paid subscriptions or one-time upgrade packs
    p. Purchase plan or upgrade pack
    q. View plan status and payment history
    r. Renew or cancel subscription

## Actors
1. OJT Student
2. Administrator
3. Google Sign-In Service
4. Email Service
5. AI Writing Service
6. Payment Gateway

## Generalizations

## Communications
1 -> {A, C, D, E, F, G, H, I}
A <- {3, 4}
B <- 2
G <- 5
I <- 6

## Relationships
a <- A
b <- A
c <- A
d <- B
e <- B
C -> f
D -> g
h <- D
E -> i
j <- E
F -> k
l <- F
G -> {m, n}
H -> o
I -> q
p <- I
r <- I

## Specifications
A:
- pre-condition: The student has a valid email address or Google account.
- post-condition: The student is authenticated with an active session or signed out cleanly.
- exception: If the credentials are invalid or unverified, then show an authentication error on the sign-in page.
B:
- pre-condition: The administrator is authenticated with an active administrator role.
- post-condition: The target user account status or role is updated in the system.
- exception: If the target account cannot be found or modified, then show an account management error on the administration page.
C:
- pre-condition: The student is signed in to an active account.
- post-condition: The student profile and internship placement details are saved.
- exception: If required profile or internship placement fields are invalid, then show validation errors on the profile page.
D:
- pre-condition: The student is signed in with an active internship profile.
- post-condition: The activity entry and updated hours total are saved and reflected on the timeline.
- exception: If the activity date, description, or work hours are invalid, then show validation errors on the activity entry form.
E:
- pre-condition: The student is signed in and has an existing activity entry.
- post-condition: The evidence screenshot and caption are stored privately and linked to the activity entry.
- exception: If the confidentiality notice is unacknowledged or the file format is unsupported, then show an upload error on the evidence panel.
F:
- pre-condition: The student is signed in and has opened an activity entry.
- post-condition: The original description is stored immutably and a timestamped revision record is saved.
- exception: If the reflection text is empty or the revision fails to save, then show a save error on the entry editor.
G:
- pre-condition: The student is signed in, has saved original entry text, and has remaining daily AI quota.
- post-condition: The AI suggestion is logged with provenance and applied only if explicitly accepted by the student.
- exception: If AI consent is not granted, the daily limit is reached, or the AI service fails, then show a status error on the enhancement panel.
H:
- pre-condition: The student is signed in and has at least one recorded activity entry.
- post-condition: A report-ready DOCX file containing the profile, hours summary, entries, and captioned figures is downloaded.
- exception: If no entries are selected or an evidence image fails to load, then show an export error on the export page.
I:
- pre-condition: The student is signed in and has access to a supported local payment channel.
- post-condition: The subscription entitlement or one-time upgrade pack is activated and the payment receipt is recorded.
- exception: If the payment gateway declines or cancels the transaction, then show a payment error on the billing page.

## Basic flow
A:
1. The student opens the authentication page. -> The sign-in and registration options load.
2. The student submits email credentials or selects Google Sign-In. -> The system verifies identity with the authentication provider.
3. The system confirms the verified account. -> {"An authenticated session is created.", "The student dashboard loads."}
B:
1. The administrator opens the user management console. -> The list of user accounts and assigned roles loads.
2. The administrator selects an account and updates its role or status. -> The system validates administrator permissions.
3. The administrator confirms the change. -> {"The account record is updated.", "A confirmation message appears on the console."}
C:
1. The student opens the profile settings page. -> The personal profile and placement form loads.
2. The student enters personal details, timezone, host company, internship dates, and required hours. -> The system validates the submitted fields.
3. The student saves the form. -> {"The profile and placement details are stored.", "The hours progress target updates."}
D:
1. The student opens the new activity entry form. -> The daily log editor loads.
2. The student enters the date, title, category, activity details, and rendered hours. -> The system validates the entry inputs.
3. The student saves the entry. -> {"The activity log is stored.", "The chronological timeline and rendered hours total update."}
E:
1. The student opens the evidence panel of an activity entry. -> The confidentiality notice and upload controls appear.
2. The student acknowledges the confidentiality notice and selects a JPEG, PNG, or WebP screenshot with an optional caption. -> The system validates the file format and permissions.
3. The student submits the upload. -> {"The image is saved to private storage.", "The captioned preview appears on the entry."}
F:
1. The student opens the reflection editor on an activity entry. -> The writing area and revision history load.
2. The student writes an original description and submits it. -> The system stores the original text immutably.
3. The system records the save event. -> {"A timestamped user revision is added to history.", "The updated entry displays on the page."}
G:
1. The student selects an entry with saved original text and requests AI writing assistance. -> The system checks AI consent and daily usage limits.
2. The student confirms consent and triggers enhancement. -> The system sends the saved description to the AI Writing Service.
3. The AI Writing Service returns a clarity suggestion. -> {"The suggestion displays beside the original text.", "The student explicitly accepts or discards the revision."}
H:
1. The student opens the export page and selects entries for the report. -> The system loads profile data, hours totals, entries, and signed image links.
2. The student initiates the DOCX export. -> The browser compiles the formatted document with captioned figures.
3. The document build completes. -> {"The DOCX report downloads to the student device.", "An export confirmation displays on the page."}
I:
1. The student opens the billing page. -> Current plan status, upgrade options, and payment history load.
2. The student selects a subscription plan or one-time upgrade pack and proceeds to checkout. -> The system creates a checkout session with the Payment Gateway.
3. The student completes payment through the Payment Gateway. -> {"The Payment Gateway confirms settlement.", "The plan entitlement activates and the receipt is saved."}
```

# Feature Specification: Interactive Finding Reviews & Community Submissions

**Feature Branch**: `001-interactive-finding-reviews`

**Created**: 2026-12-09

**Status**: Draft

**Input**: User description: "also lets make it more interactive - people should be able to comment on each finding, suggest new and etc (similar to PR reviews). Which means we need kinda full user management and etc"

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Account Registration, Sign-In & Profile Management (Priority: P1)

A Czech lawyer, legal researcher, or citizen visiting `zurnalka.cz` wants to participate in reviewing statutory findings. They create an account with an email address, display name, and password (or sign in with an optional external developer account when enabled), remain signed in across page reloads, view and update their public display name/bio, change their password, and sign out cleanly.

**Why this priority**: Every interactive action (commenting, submitting a verdict, proposing a new finding, moderating) depends on verified user identity and accountable attribution.

**Independent Test**: Can be fully tested by registering a new user, signing out, signing back in, updating profile display name, and verifying public attribution never exposes the user's email address.

**Acceptance Scenarios**:

1. **Given** an anonymous visitor on `zurnalka.cz`, **When** they complete registration with a valid email, unique display name, and strong password, **Then** their account is created with the standard `user` role, they are signed in immediately, and their display name appears in the site header.
2. **Given** a registered user who signed out, **When** they sign in with valid credentials, **Then** their session is restored across page refreshes; **When** they enter an invalid password, **Then** sign-in is rejected with a generic error message without revealing whether the email exists.
3. **Given** a signed-in user viewing their profile settings, **When** they update their display name or short bio, **Then** the updated identity appears on their comments and reviews while their email address remains private to themselves and administrators.

---

### User Story 2 - PR-Review-Style Comments & Verdicts on Findings (Priority: P1)

A signed-in reader inspecting any statutory finding in the explorer opens its review thread, reads existing comments and community verdicts, posts a comment or threaded reply, and optionally attaches a structured review verdict (`confirm`, `false_positive`, `needs_context`, or `fixed_in_amendment`) similar to a code pull-request review. Readers can also endorse/upvote helpful comments and filter findings by review status.

**Why this priority**: Turning static fault listings into collaborative, auditable peer review is the core value of interactive legal debugging.

**Independent Test**: Can be fully tested by signing in as two users, posting a comment and a `confirm` verdict on a specific finding, replying to that comment as the second user, upvoting it, and verifying the finding's review summary badge updates without altering the underlying automated/proved finding record.

**Acceptance Scenarios**:

1. **Given** any finding on `zurnalka.cz`, **When** an anonymous visitor opens its detail view, **Then** they can read all public comments, threaded replies, and aggregated verdict counts (`confirm`, `false_positive`, `needs_context`, `fixed_in_amendment`), and see a clear sign-in prompt to participate.
2. **Given** a signed-in user viewing a finding, **When** they submit a comment with an optional verdict, **Then** the comment and verdict appear immediately in the thread with author display name, role badge, timestamp, and updated verdict tally.
3. **Given** a user who already submitted a verdict on a finding, **When** they submit a new verdict on the same finding, **Then** their active verdict updates to the latest choice (one active verdict per user per finding) while preserving comment history.
4. **Given** a finding with community verdicts, **When** any user views that finding, **Then** the automated/formal proof status (`proved`, `mechanical`, `reading`) remains visually and structurally separate from community review verdicts.

---

### User Story 3 - Suggesting New Statutory Findings (Priority: P2)

A signed-in user who discovers a Czech statutory error not yet caught by the automated pipeline submits a structured "Suggest Finding" form specifying the act citation (e.g., `89/2012 Sb.`), provision (`§ 123 odst. 4`), official `e-sbirka.cz` URL, exact quoted Czech text, fault family and kind, and a clear explanation. The submission enters a visible triage queue where reviewers can discuss it and approve or reject it.

**Why this priority**: Legal experts can catch nuanced semantic and logical contradictions that mechanical rules miss, steadily growing the public dataset.

**Independent Test**: Can be fully tested by submitting a new finding as a regular user, verifying it appears in the pending submissions queue (not mixed into proved findings), and approving it as a reviewer so it appears publicly with clear "Community Submitted / Approved" provenance.

**Acceptance Scenarios**:

1. **Given** a signed-in user on the "Suggest Finding" form, **When** they submit a complete report with citation, `e-sbirka.cz` link, exact Czech quote, family, kind, and explanation, **Then** a new pending submission is created with a shareable link and an open review thread.
2. **Given** an incomplete submission missing the statutory quote or valid `e-sbirka.cz` citation, **When** the user submits the form, **Then** the system rejects it with clear field-level validation errors.
3. **Given** a pending community submission, **When** a reviewer approves it, **Then** it becomes publicly visible in the explorer clearly badged as community-verified (distinct from Lean-proved findings); **When** a reviewer rejects it with a reason, **Then** its status becomes `rejected` with the reviewer's rationale visible to the submitter.

---

### User Story 4 - Role Management & Moderation Tools (Priority: P3)

An administrator manages user roles (`user`, `reviewer`, `admin`), moderates spam or off-topic comments (hide/restore with audit reason), locks abusive threads, and oversees the community submission triage queue. Reviewers can triage community submissions and hide/restore spam comments, while regular users can edit or delete only their own comments.

**Why this priority**: Publicly accessible user accounts and comment threads on `zurnalka.cz` require lightweight, accountable moderation to keep legal discussions high-signal.

**Independent Test**: Can be fully tested by promoting a user to `reviewer` as an `admin`, verifying the promoted user can approve a pending submission and hide a spam comment, while a regular `user` receives an authorization denial for moderation actions.

**Acceptance Scenarios**:

1. **Given** an `admin` user in the moderation view, **When** they change another user's role to `reviewer` or suspend an abusive account, **Then** the role change or suspension takes effect immediately and suspended users cannot post or sign in.
2. **Given** a `reviewer` or `admin` viewing a spam comment, **When** they hide the comment with a moderation reason, **Then** the public view replaces the comment body with a neutral moderation notice while retaining an audit trail of who hid it and why.
3. **Given** a regular `user` who posted a comment, **When** they edit or delete their own comment, **Then** the change succeeds (marking edited comments with an "edited" indicator); **When** they attempt to edit or delete another user's comment, **Then** the action is denied.

---

### Edge Cases

- What happens when an anonymous user attempts to post a comment, cast a verdict, or submit a new finding? The action is rejected with an authentication-required response and the UI prompts sign-in without losing drafted text in the current tab.
- What happens when a user submits spam or floods registration/comment endpoints? Rate limiting throttles excessive requests with a clear retry-after notice.
- What happens when a user submits a finding referencing an act or provision that already has an existing automated finding? The system displays matching existing findings for that provision so the user can comment on the existing finding instead of creating a duplicate.
- What happens when the underlying automated dataset (`results/`) is refreshed after a new corpus run? Existing comments and verdicts remain attached to their stable finding ID (`fault_id`), and any finding no longer present in the new corpus is preserved as archived rather than silently dropping its discussion history.
- What happens when a user tries to inject HTML or scripts in comments, display names, or statutory quotes? All user-supplied text is rendered safely as escaped text (never unescaped HTML).

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST allow visitors to register an account using an email address, unique display name, and password (minimum 10 characters), and sign in or sign out reliably across browser sessions.
- **FR-002**: System MUST support optional external sign-in via GitHub when configured by the site operator, linking or creating a local user profile seamlessly.
- **FR-003**: System MUST assign every user one of three roles (`user`, `reviewer`, `admin`), defaulting new registrations to `user`, with a secure operator bootstrap mechanism for the initial `admin` account.
- **FR-004**: System MUST allow signed-in users to view and update their display name, optional bio/affiliation, and password, while keeping email addresses private from public views.
- **FR-005**: System MUST display a PR-review-style discussion thread on every finding supporting top-level comments, single-level threaded replies, author editing/deletion of own comments, and comment upvotes (at most one upvote per user per comment).
- **FR-006**: System MUST allow signed-in users to submit and update one active review verdict per finding from the set: `confirm`, `false_positive`, `needs_context`, and `fixed_in_amendment`, and display aggregated verdict counts both inside the finding detail view and on explorer rows.
- **FR-007**: System MUST keep all automated/formal finding attributes (`proved`, `mechanical`, `reading`, Lean provenance, official text) strictly immutable and visually distinct from community reviews and verdicts.
- **FR-008**: System MUST provide a structured "Suggest Finding" workflow requiring act citation, provision citation, `e-sbirka.cz` URL, exact quoted Czech text, family, kind, and explanation, placing new submissions into a `pending` triage queue with its own review thread.
- **FR-009**: System MUST allow `reviewer` and `admin` users to transition community submissions between `pending`, `approved`, and `rejected` (with a required rationale for rejection) and display approved community findings distinctly in the public explorer.
- **FR-010**: System MUST allow `reviewer` and `admin` users to hide/restore comments and lock/unlock finding threads, and allow `admin` users to manage user roles and suspend/unsuspend accounts, recording every moderation action in an audit log.
- **FR-011**: System MUST protect all accounts and mutating actions with strong password hashing, session revocation on logout/suspension, cross-site request protection, input length/format validation, safe output escaping, and rate limiting.
- **FR-012**: System MUST remain fully browsable in read-only mode for anonymous visitors (viewing all findings, comments, verdicts, and approved submissions without signing in).

### Key Entities

- **User**: A registered participant with unique email (private), unique display name (public), optional bio/affiliation, role (`user`, `reviewer`, `admin`), status (`active`, `suspended`), optional external identity link, and creation/update timestamps.
- **Session**: An active authenticated login bound to a user, with expiration and revocation state.
- **FindingComment**: A comment or reply attached to a `fault_id` (or community submission), containing author reference, optional parent comment reference, plain-text body, edit timestamp, moderation status (`visible`, `hidden`, `deleted`), and moderation reason.
- **FindingVerdict**: A user's active PR-style review verdict (`confirm`, `false_positive`, `needs_context`, `fixed_in_amendment`) on a specific `fault_id`, uniquely constrained to one active verdict per `(user, fault_id)` pair.
- **CommentVote**: A user's upvote on a specific comment, uniquely constrained to one vote per `(user, comment)` pair.
- **SuggestedFinding**: A community-submitted statutory fault candidate carrying act citation, provision citation, `e-sbirka.cz` URL, exact Czech quote (`words`), family, kind, explanation, submitter reference, triage status (`pending`, `approved`, `rejected`), reviewer reference, and decision rationale.
- **ModerationEvent**: An immutable audit record capturing actor, target type/ID, action taken (hide/restore comment, lock/unlock thread, role change, suspend/unsuspend user, approve/reject submission), reason, and timestamp.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A new visitor can register, sign in, and post their first comment + review verdict on a finding in under 90 seconds on their first attempt.
- **SC-002**: 100% of public pages and finding threads remain readable without signing in, and 100% of public responses exclude user email addresses and credential data.
- **SC-003**: A signed-in user can submit a new finding proposal with exact Czech statutory quote and `e-sbirka.cz` citation in under 2 minutes, and a reviewer can approve or reject it in under 30 seconds.
- **SC-004**: 100% of automated/Lean-proved finding records remain unchanged by community review actions, and community verdicts/submissions are clearly distinguished from kernel-proved findings in every view.
- **SC-005**: Refreshing the automated statutory dataset preserves 100% of existing comments, verdicts, and moderation history tied to stable finding IDs.
- **SC-006**: Unauthorized attempts to perform reviewer/admin actions or edit another user's content are rejected 100% of the time, and automated abuse floods are throttled before degrading normal browsing.

## Assumptions

- **Primary audience language**: UI labels and editorial copy continue the Czech-first bilingual convention established on `zurnalka.cz`, while fault family/kind codes stay aligned with `SCHEMA.md`.
- **Standalone auth default**: Email + password authentication works out of the box without requiring external OAuth setup; GitHub sign-in is an optional enhancement activated when operator credentials are configured.
- **Email delivery**: For v1, account registration does not block on an external SMTP email-verification server (avoiding mail-server deliverability friction on a personal homelab); password resets can be handled via signed-in password change or admin-issued one-time reset token until optional SMTP is added.
- **Single-level reply threading**: Replies nest one level under top-level comments (matching GitHub PR review threads) to keep discussions readable on mobile and desktop.
- **Moderation bootstrap**: The first administrator account is provisioned via operator configuration on the homelab host rather than a public self-promotion route.

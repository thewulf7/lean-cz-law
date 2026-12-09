# Data Model: Interactive Finding Reviews & Community Submissions

**Feature**: `001-interactive-finding-reviews`
**Database**: SQLite 3 (WAL mode, `PRAGMA foreign_keys = ON`, dedicated file `/data/zurnalka.db`)

All automated/Lean-proved findings remain read-only in `results/faults.sqlite` / `results/faults.json`. This database stores exclusively user accounts, sessions, PR-style reviews, community submissions, and moderation audit records.

## Tables & Constraints

### 1. `users`
| Column | Type | Constraints | Notes |
| --- | --- | --- | --- |
| `id` | `TEXT` | `PRIMARY KEY` | UUIDv4 |
| `email` | `TEXT` | `NOT NULL UNIQUE` | Stored lowercase/trimmed; NEVER returned in public endpoints |
| `display_name` | `TEXT` | `NOT NULL UNIQUE` | 2-40 chars, public attribution |
| `bio` | `TEXT` | `NOT NULL DEFAULT ''` | Max 240 chars (e.g. affiliation/expertise) |
| `password_hash` | `TEXT` | `NULL` | Argon2id PHC string (nullable only for OAuth-only users) |
| `github_id` | `TEXT` | `NULL UNIQUE` | Optional GitHub numeric user ID |
| `role` | `TEXT` | `NOT NULL DEFAULT 'user' CHECK (role IN ('user','reviewer','admin'))` | RBAC role |
| `status` | `TEXT` | `NOT NULL DEFAULT 'active' CHECK (status IN ('active','suspended'))` | Account standing |
| `created_at` | `TEXT` | `NOT NULL` | RFC 3339 UTC |
| `updated_at` | `TEXT` | `NOT NULL` | RFC 3339 UTC |

### 2. `sessions`
| Column | Type | Constraints | Notes |
| --- | --- | --- | --- |
| `token_hash` | `TEXT` | `PRIMARY KEY` | SHA-256 hex of opaque 32-byte cookie token |
| `user_id` | `TEXT` | `NOT NULL REFERENCES users(id) ON DELETE CASCADE` | Owner |
| `created_at` | `TEXT` | `NOT NULL` | RFC 3339 UTC |
| `expires_at` | `TEXT` | `NOT NULL` | Default +14 days |
| `revoked_at` | `TEXT` | `NULL` | Non-null once logged out / revoked |

Index: `idx_sessions_user_id ON sessions(user_id)`.

### 3. `finding_comments`
| Column | Type | Constraints | Notes |
| --- | --- | --- | --- |
| `id` | `TEXT` | `PRIMARY KEY` | UUIDv4 |
| `target_type` | `TEXT` | `NOT NULL CHECK (target_type IN ('fault','suggestion'))` | Automated `fault_id` or community `suggestion_id` |
| `target_id` | `TEXT` | `NOT NULL` | Stable `fault_id` (e.g. `f_aecd659e40ec`) or `suggested_findings.id` |
| `parent_id` | `TEXT` | `NULL REFERENCES finding_comments(id) ON DELETE CASCADE` | Null for top-level; must point to a top-level comment (single-level nesting) |
| `author_id` | `TEXT` | `NOT NULL REFERENCES users(id)` | Comment author |
| `body` | `TEXT` | `NOT NULL` | 1-4000 chars plain text (escaped on render) |
| `verdict` | `TEXT` | `NULL CHECK (verdict IS NULL OR verdict IN ('confirm','false_positive','needs_context','fixed_in_amendment'))` | Optional verdict tag recorded at post time |
| `status` | `TEXT` | `NOT NULL DEFAULT 'visible' CHECK (status IN ('visible','hidden','deleted'))` | Visibility state |
| `moderation_reason` | `TEXT` | `NULL` | Required when `status = 'hidden'` |
| `created_at` | `TEXT` | `NOT NULL` | RFC 3339 UTC |
| `updated_at` | `TEXT` | `NOT NULL` | RFC 3339 UTC |
| `edited_at` | `TEXT` | `NULL` | Set when author edits body |

Indexes: `idx_comments_target ON finding_comments(target_type, target_id, created_at)`, `idx_comments_parent ON finding_comments(parent_id)`.

### 4. `finding_verdicts`
| Column | Type | Constraints | Notes |
| --- | --- | --- | --- |
| `fault_id` | `TEXT` | `NOT NULL` | Stable finding ID |
| `user_id` | `TEXT` | `NOT NULL REFERENCES users(id) ON DELETE CASCADE` | Reviewer |
| `verdict` | `TEXT` | `NOT NULL CHECK (verdict IN ('confirm','false_positive','needs_context','fixed_in_amendment'))` | Active verdict |
| `updated_at` | `TEXT` | `NOT NULL` | RFC 3339 UTC |
| | | `PRIMARY KEY (fault_id, user_id)` | Enforces 1 active verdict per user per finding |

Index: `idx_verdicts_fault ON finding_verdicts(fault_id)`.

### 5. `comment_votes`
| Column | Type | Constraints | Notes |
| --- | --- | --- | --- |
| `comment_id` | `TEXT` | `NOT NULL REFERENCES finding_comments(id) ON DELETE CASCADE` | Target comment |
| `user_id` | `TEXT` | `NOT NULL REFERENCES users(id) ON DELETE CASCADE` | Voter |
| `created_at` | `TEXT` | `NOT NULL` | RFC 3339 UTC |
| | | `PRIMARY KEY (comment_id, user_id)` | Enforces 1 upvote per user per comment |

### 6. `thread_locks`
| Column | Type | Constraints | Notes |
| --- | --- | --- | --- |
| `target_type` | `TEXT` | `NOT NULL CHECK (target_type IN ('fault','suggestion'))` | Scope |
| `target_id` | `TEXT` | `NOT NULL` | Stable ID |
| `locked_by` | `TEXT` | `NOT NULL REFERENCES users(id)` | Moderator |
| `reason` | `TEXT` | `NOT NULL` | Visible lock reason |
| `locked_at` | `TEXT` | `NOT NULL` | RFC 3339 UTC |
| | | `PRIMARY KEY (target_type, target_id)` | Presence means locked |

### 7. `suggested_findings`
| Column | Type | Constraints | Notes |
| --- | --- | --- | --- |
| `id` | `TEXT` | `PRIMARY KEY` | Prefix `sug_<12hex>` |
| `submitter_id` | `TEXT` | `NOT NULL REFERENCES users(id)` | Author |
| `act_citation` | `TEXT` | `NOT NULL` | e.g. `89/2012 Sb.` |
| `provision_citation` | `TEXT` | `NOT NULL` | e.g. `§ 123 odst. 4` |
| `official_url` | `TEXT` | `NOT NULL` | Must start with `https://www.e-sbirka.cz/` or `https://e-sbirka.gov.cz/` |
| `words` | `TEXT` | `NOT NULL` | Exact quoted Czech statutory text (5-2000 chars) |
| `family` | `TEXT` | `NOT NULL CHECK (family IN ('reference','numbering','wording','logic','outdated'))` | Matches `SCHEMA.md` |
| `kind` | `TEXT` | `NOT NULL` | Validated against 19 `FaultKind` values |
| `explanation` | `TEXT` | `NOT NULL` | 10-4000 chars |
| `status` | `TEXT` | `NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','approved','rejected'))` | Triage state |
| `reviewer_id` | `TEXT` | `NULL REFERENCES users(id)` | Set on approve/reject |
| `decision_note` | `TEXT` | `NULL` | Required on reject, optional on approve |
| `created_at` | `TEXT` | `NOT NULL` | RFC 3339 UTC |
| `reviewed_at` | `TEXT` | `NULL` | RFC 3339 UTC |

Index: `idx_suggestions_status ON suggested_findings(status, created_at DESC)`.

### 8. `moderation_events`
| Column | Type | Constraints | Notes |
| --- | --- | --- | --- |
| `id` | `INTEGER` | `PRIMARY KEY AUTOINCREMENT` | Monotonic audit ID |
| `actor_id` | `TEXT` | `NOT NULL REFERENCES users(id)` | Reviewer or admin |
| `action` | `TEXT` | `NOT NULL` | `hide_comment`, `restore_comment`, `lock_thread`, `unlock_thread`, `approve_suggestion`, `reject_suggestion`, `change_role`, `suspend_user`, `unsuspend_user` |
| `target_type` | `TEXT` | `NOT NULL` | `comment`, `thread`, `suggestion`, `user` |
| `target_id` | `TEXT` | `NOT NULL` | Target identifier |
| `reason` | `TEXT` | `NOT NULL DEFAULT ''` | Rationale |
| `created_at` | `TEXT` | `NOT NULL` | RFC 3339 UTC |

## State Transitions

- **SuggestedFinding**: `pending` -> `approved` (reviewer/admin) | `pending` -> `rejected` (reviewer/admin with non-empty `decision_note`) | `rejected` -> `approved` (re-review by reviewer/admin).
- **FindingComment**: `visible` -> `hidden` (reviewer/admin with reason) -> `visible` (restore); `visible` -> `deleted` (author self-delete; body cleared to `""`).
- **User**: `active` <-> `suspended` (admin; suspending immediately revokes all active `sessions` for that user).

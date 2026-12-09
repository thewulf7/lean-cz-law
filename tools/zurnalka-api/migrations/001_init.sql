CREATE TABLE IF NOT EXISTS users (
    id TEXT PRIMARY KEY,
    email TEXT NOT NULL UNIQUE,
    display_name TEXT NOT NULL UNIQUE,
    bio TEXT NOT NULL DEFAULT '',
    password_hash TEXT NULL,
    github_id TEXT NULL UNIQUE,
    role TEXT NOT NULL DEFAULT 'user' CHECK (role IN ('user', 'reviewer', 'admin')),
    status TEXT NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'suspended')),
    created_at TEXT NOT NULL,
    updated_at TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS sessions (
    token_hash TEXT PRIMARY KEY,
    user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    created_at TEXT NOT NULL,
    expires_at TEXT NOT NULL,
    revoked_at TEXT NULL
);

CREATE INDEX IF NOT EXISTS idx_sessions_user_id ON sessions(user_id);

CREATE TABLE IF NOT EXISTS finding_comments (
    id TEXT PRIMARY KEY,
    target_type TEXT NOT NULL CHECK (target_type IN ('fault', 'suggestion')),
    target_id TEXT NOT NULL,
    parent_id TEXT NULL REFERENCES finding_comments(id) ON DELETE CASCADE,
    author_id TEXT NOT NULL REFERENCES users(id),
    body TEXT NOT NULL,
    verdict TEXT NULL CHECK (verdict IS NULL OR verdict IN ('confirm', 'false_positive', 'needs_context', 'fixed_in_amendment')),
    status TEXT NOT NULL DEFAULT 'visible' CHECK (status IN ('visible', 'hidden', 'deleted')),
    moderation_reason TEXT NULL,
    created_at TEXT NOT NULL,
    updated_at TEXT NOT NULL,
    edited_at TEXT NULL
);

CREATE INDEX IF NOT EXISTS idx_comments_target ON finding_comments(target_type, target_id, created_at);
CREATE INDEX IF NOT EXISTS idx_comments_parent ON finding_comments(parent_id);

CREATE TABLE IF NOT EXISTS finding_verdicts (
    fault_id TEXT NOT NULL,
    user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    verdict TEXT NOT NULL CHECK (verdict IN ('confirm', 'false_positive', 'needs_context', 'fixed_in_amendment')),
    updated_at TEXT NOT NULL,
    PRIMARY KEY (fault_id, user_id)
);

CREATE INDEX IF NOT EXISTS idx_verdicts_fault ON finding_verdicts(fault_id);

CREATE TABLE IF NOT EXISTS comment_votes (
    comment_id TEXT NOT NULL REFERENCES finding_comments(id) ON DELETE CASCADE,
    user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    created_at TEXT NOT NULL,
    PRIMARY KEY (comment_id, user_id)
);

CREATE TABLE IF NOT EXISTS thread_locks (
    target_type TEXT NOT NULL CHECK (target_type IN ('fault', 'suggestion')),
    target_id TEXT NOT NULL,
    locked_by TEXT NOT NULL REFERENCES users(id),
    reason TEXT NOT NULL,
    locked_at TEXT NOT NULL,
    PRIMARY KEY (target_type, target_id)
);

CREATE TABLE IF NOT EXISTS suggested_findings (
    id TEXT PRIMARY KEY,
    submitter_id TEXT NOT NULL REFERENCES users(id),
    act_citation TEXT NOT NULL,
    provision_citation TEXT NOT NULL,
    official_url TEXT NOT NULL,
    words TEXT NOT NULL,
    family TEXT NOT NULL CHECK (family IN ('reference', 'numbering', 'wording', 'logic', 'outdated')),
    kind TEXT NOT NULL,
    explanation TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'approved', 'rejected')),
    reviewer_id TEXT NULL REFERENCES users(id),
    decision_note TEXT NULL,
    created_at TEXT NOT NULL,
    reviewed_at TEXT NULL
);

CREATE INDEX IF NOT EXISTS idx_suggestions_status ON suggested_findings(status, created_at DESC);

CREATE TABLE IF NOT EXISTS moderation_events (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    actor_id TEXT NOT NULL REFERENCES users(id),
    action TEXT NOT NULL,
    target_type TEXT NOT NULL,
    target_id TEXT NOT NULL,
    reason TEXT NOT NULL DEFAULT '',
    created_at TEXT NOT NULL
);

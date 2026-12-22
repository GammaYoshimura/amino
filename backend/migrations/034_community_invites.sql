CREATE TABLE community_invites (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    community_id uuid NOT NULL REFERENCES communities(id) ON DELETE CASCADE,
    created_by uuid NOT NULL REFERENCES accounts(id) ON DELETE CASCADE,
    token_hash bytea NOT NULL UNIQUE CHECK (octet_length(token_hash) = 32),
    max_uses integer NOT NULL DEFAULT 50 CHECK (max_uses BETWEEN 1 AND 500),
    used_count integer NOT NULL DEFAULT 0 CHECK (used_count BETWEEN 0 AND max_uses),
    expires_at timestamptz NOT NULL,
    revoked_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX community_invites_community_idx
    ON community_invites(community_id, created_at DESC);
GRANT SELECT, INSERT ON community_invites TO amino;
GRANT UPDATE (used_count, revoked_at) ON community_invites TO amino;

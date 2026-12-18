CREATE TABLE community_aliases (
    community_id uuid NOT NULL,
    account_id uuid NOT NULL,
    alias text NOT NULL CHECK (length(btrim(alias)) BETWEEN 1 AND 32),
    updated_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (community_id, account_id),
    FOREIGN KEY (community_id, account_id)
        REFERENCES memberships(community_id, account_id) ON DELETE CASCADE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON community_aliases TO amino;

CREATE TABLE community_profiles (
    community_id uuid NOT NULL,
    account_id uuid NOT NULL,
    bio text NOT NULL DEFAULT '' CHECK (length(bio) <= 500),
    language text NOT NULL DEFAULT 'es'
        CHECK (language ~ '^[A-Za-z]{2,3}(-[A-Za-z0-9]{2,8})*$'),
    updated_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (community_id, account_id),
    FOREIGN KEY (community_id, account_id)
        REFERENCES memberships(community_id, account_id) ON DELETE CASCADE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON community_profiles TO amino;

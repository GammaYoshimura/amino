CREATE TABLE post_likes (
    post_id uuid NOT NULL REFERENCES posts(id) ON DELETE CASCADE,
    account_id uuid NOT NULL REFERENCES accounts(id) ON DELETE CASCADE,
    created_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (post_id, account_id)
);
GRANT SELECT, INSERT, DELETE ON post_likes TO amino;

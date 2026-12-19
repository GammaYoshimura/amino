CREATE TABLE post_delete_requests (
    author_id uuid NOT NULL REFERENCES accounts(id) ON DELETE CASCADE,
    request_key uuid NOT NULL,
    post_id uuid NOT NULL,
    request_hash bytea NOT NULL CHECK (octet_length(request_hash) = 32),
    created_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (author_id, request_key),
    FOREIGN KEY (post_id, author_id)
        REFERENCES posts(id, author_id) ON DELETE CASCADE
);

GRANT SELECT, INSERT ON post_delete_requests TO amino;

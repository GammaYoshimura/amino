ALTER TABLE posts
    ADD COLUMN version integer NOT NULL DEFAULT 1 CHECK (version > 0),
    ADD COLUMN edited_at timestamptz;

ALTER TABLE posts ADD CONSTRAINT posts_id_author_unique UNIQUE (id, author_id);

CREATE TABLE post_edit_requests (
    post_id uuid NOT NULL,
    author_id uuid NOT NULL REFERENCES accounts(id) ON DELETE CASCADE,
    request_key uuid NOT NULL,
    request_hash bytea NOT NULL CHECK (octet_length(request_hash) = 32),
    resulting_version integer NOT NULL CHECK (resulting_version > 1),
    resulting_edited_at timestamptz NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (post_id, author_id, request_key),
    FOREIGN KEY (post_id, author_id)
        REFERENCES posts(id, author_id) ON DELETE CASCADE
);

GRANT UPDATE ON posts TO amino;
GRANT SELECT, INSERT ON post_edit_requests TO amino;

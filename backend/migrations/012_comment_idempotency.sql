ALTER TABLE comments
    ADD COLUMN create_request_key uuid,
    ADD COLUMN create_request_hash bytea;

ALTER TABLE comments ADD CONSTRAINT comments_create_request_pair CHECK (
    (create_request_key IS NULL AND create_request_hash IS NULL)
    OR (create_request_key IS NOT NULL AND create_request_hash IS NOT NULL AND octet_length(create_request_hash)=32)
);

CREATE UNIQUE INDEX comments_create_request_author
    ON comments(author_id, create_request_key)
    WHERE create_request_key IS NOT NULL;

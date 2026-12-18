ALTER TABLE chat_messages
    ADD COLUMN client_nonce uuid,
    ADD COLUMN request_hash bytea;

ALTER TABLE chat_messages ADD CONSTRAINT chat_messages_nonce_pair CHECK (
    (client_nonce IS NULL AND request_hash IS NULL)
    OR (client_nonce IS NOT NULL AND request_hash IS NOT NULL AND octet_length(request_hash)=32)
);

CREATE UNIQUE INDEX chat_messages_client_nonce
    ON chat_messages(chat_id, account_id, client_nonce)
    WHERE client_nonce IS NOT NULL;

CREATE TABLE chat_read_positions (
    chat_id uuid NOT NULL REFERENCES chats(id) ON DELETE CASCADE,
    account_id uuid NOT NULL REFERENCES accounts(id) ON DELETE CASCADE,
    last_read_message_id bigint NOT NULL DEFAULT 0 CHECK (last_read_message_id >= 0),
    updated_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (chat_id, account_id)
);
GRANT SELECT, INSERT, UPDATE ON chat_read_positions TO amino;

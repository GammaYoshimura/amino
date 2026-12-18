CREATE TABLE chats (
 id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
 community_id uuid NOT NULL REFERENCES communities(id) ON DELETE CASCADE,
 name text NOT NULL CHECK (length(btrim(name)) BETWEEN 2 AND 60),
 created_by uuid NOT NULL REFERENCES accounts(id),
 created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE chat_members (
 chat_id uuid NOT NULL REFERENCES chats(id) ON DELETE CASCADE,
 account_id uuid NOT NULL REFERENCES accounts(id) ON DELETE CASCADE,
 joined_at timestamptz NOT NULL DEFAULT now(),
 PRIMARY KEY(chat_id,account_id)
);
CREATE TABLE chat_messages (
 id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 chat_id uuid NOT NULL REFERENCES chats(id) ON DELETE CASCADE,
 account_id uuid NOT NULL REFERENCES accounts(id) ON DELETE CASCADE,
 body text NOT NULL CHECK (length(btrim(body)) BETWEEN 1 AND 2000),
 created_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX chat_messages_history ON chat_messages(chat_id,id DESC);
GRANT SELECT, INSERT ON chats,chat_members,chat_messages TO amino;
GRANT USAGE, SELECT ON SEQUENCE chat_messages_id_seq TO amino;

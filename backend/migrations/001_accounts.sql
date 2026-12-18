-- La aplicación normaliza el correo antes de persistirlo.
CREATE TABLE accounts (
    id uuid PRIMARY KEY,
    email text NOT NULL CHECK (email = lower(btrim(email)) AND length(email) BETWEEN 3 AND 254),
    password_hash text NOT NULL CHECK (length(password_hash) BETWEEN 32 AND 512),
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT accounts_email_unique UNIQUE (email)
);
GRANT SELECT, INSERT, UPDATE ON accounts TO amino;

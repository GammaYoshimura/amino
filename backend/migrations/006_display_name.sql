ALTER TABLE accounts ADD COLUMN display_name text;
UPDATE accounts SET display_name='Miembro-'||substr(id::text,1,6);
ALTER TABLE accounts ALTER COLUMN display_name SET NOT NULL;
ALTER TABLE accounts ALTER COLUMN display_name SET DEFAULT ('Miembro-'||substr(gen_random_uuid()::text,1,6));
ALTER TABLE accounts ADD CONSTRAINT accounts_display_name_length CHECK (length(btrim(display_name)) BETWEEN 2 AND 32);
GRANT SELECT, UPDATE ON accounts TO amino;

CREATE SCHEMA api;

CREATE TABLE api.notes (
  id SERIAL PRIMARY KEY,
  note TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT now()
);

INSERT INTO api.notes (note) VALUES ('first note'), ('second note');

CREATE ROLE web_anon NOLOGIN;
GRANT USAGE ON SCHEMA api TO web_anon;
GRANT SELECT, INSERT ON api.notes TO web_anon;
GRANT USAGE ON SEQUENCE api.notes_id_seq TO web_anon;

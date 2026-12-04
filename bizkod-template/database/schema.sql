-- Šema baze (SQLite). Izvršava je backend/src/db.js pri pokretanju.
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS korisnik (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    ime             TEXT    NOT NULL,
    email           TEXT    NOT NULL UNIQUE,
    lozinka_hash    TEXT    NOT NULL,
    max_sati_dnevno INTEGER NOT NULL DEFAULT 4 CHECK (max_sati_dnevno BETWEEN 1 AND 16),
    kreiran         TEXT    NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS predmet (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    korisnik_id INTEGER NOT NULL REFERENCES korisnik(id) ON DELETE CASCADE,
    naziv       TEXT    NOT NULL,
    espb        INTEGER,
    boja        TEXT    NOT NULL DEFAULT '#3b82f6'
);

CREATE TABLE IF NOT EXISTS obaveza (
    id           INTEGER PRIMARY KEY AUTOINCREMENT,
    predmet_id   INTEGER NOT NULL REFERENCES predmet(id) ON DELETE CASCADE,
    naziv        TEXT    NOT NULL,
    tip          TEXT    NOT NULL CHECK (tip IN ('ispit', 'kolokvijum', 'projekat', 'domaci')),
    rok          TEXT    NOT NULL,              -- YYYY-MM-DD
    procena_sati INTEGER NOT NULL CHECK (procena_sati > 0),
    prioritet    INTEGER NOT NULL DEFAULT 2 CHECK (prioritet BETWEEN 1 AND 3),
    zavrsena     INTEGER NOT NULL DEFAULT 0     -- 0/1
);

CREATE TABLE IF NOT EXISTS plan_stavka (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    korisnik_id INTEGER NOT NULL REFERENCES korisnik(id) ON DELETE CASCADE,
    obaveza_id  INTEGER NOT NULL REFERENCES obaveza(id) ON DELETE CASCADE,
    datum       TEXT    NOT NULL,               -- YYYY-MM-DD
    sati        INTEGER NOT NULL CHECK (sati > 0),
    zavrseno    INTEGER NOT NULL DEFAULT 0      -- 0/1
);

CREATE INDEX IF NOT EXISTS idx_predmet_korisnik ON predmet(korisnik_id);
CREATE INDEX IF NOT EXISTS idx_obaveza_predmet  ON obaveza(predmet_id);
CREATE INDEX IF NOT EXISTS idx_stavka_korisnik_datum ON plan_stavka(korisnik_id, datum);

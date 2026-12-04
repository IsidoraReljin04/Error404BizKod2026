-- Demo podaci za razvoj i prezentaciju.
-- Rokovi su relativni u odnosu na današnji dan, pa demo uvek izgleda aktuelno.
--
-- Demo nalog: demo@student.rs / demo123
-- HASH_LOZINKE zameniti pravim bcrypt hešom kad se instalira backend:
--   cd backend && node -e "console.log(require('bcryptjs').hashSync('demo123', 10))"

INSERT INTO korisnik (id, ime, email, lozinka_hash, max_sati_dnevno)
VALUES (1, 'Demo Student', 'demo@student.rs', 'HASH_LOZINKE', 4);

INSERT INTO predmet (id, korisnik_id, naziv, espb, boja) VALUES
    (1, 1, 'Baze podataka',            6, '#3b82f6'),
    (2, 1, 'Matematička analiza 2',    7, '#ef4444'),
    (3, 1, 'Veb programiranje',        6, '#10b981');

INSERT INTO obaveza (predmet_id, naziv, tip, rok, procena_sati, prioritet) VALUES
    (1, 'Kolokvijum 1 — SQL',          'kolokvijum', date('now', '+5 days'),  8, 3),
    (1, 'Projekat — model baze',       'projekat',   date('now', '+14 days'), 12, 2),
    (2, 'Domaći 3 — integrali',        'domaci',     date('now', '+3 days'),  4, 2),
    (2, 'Ispit — pismeni deo',         'ispit',      date('now', '+20 days'), 20, 3),
    (3, 'Domaći — React komponente',   'domaci',     date('now', '+7 days'),  5, 1),
    (3, 'Projekat — veb aplikacija',   'projekat',   date('now', '+25 days'), 15, 2);

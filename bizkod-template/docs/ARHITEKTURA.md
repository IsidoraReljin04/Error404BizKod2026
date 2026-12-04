# Arhitektura

## Tehnologije i zašto
| Sloj | Tehnologija | Razlog |
|---|---|---|
| Frontend | React + Vite + Tailwind, react-router-dom | brz start, ceo tim zna JS |
| Backend | Node.js + Express | isti jezik kao front — svako radi ceo svoj feature |
| Baza | SQLite (better-sqlite3) | jedan fajl, bez servera, sinhroni API |
| Auth | bcryptjs + jsonwebtoken (JWT) | jednostavno, bez sesija |

## Komponente

```
[ React (Vite, :5173) ]  --HTTP/JSON + JWT-->  [ Express API (:3000/api) ]  -->  [ SQLite fajl ]
```

## Podela po feature-ima
Svaka osoba radi ceo vertikalni feature (baza → API → UI) u svom folderu.

| Osoba | Feature | Folderi |
|---|---|---|
| 1 (Lead) | Nalozi (registracija, login, JWT, zaštićene rute) + skelet | `backend/src/features/auth`, `backend/src/middleware`, `frontend/src/features/auth`, `frontend/src/context` |
| 2 | Predmeti i obaveze (CRUD) + seed podaci | `backend/src/features/predmeti`, `backend/src/features/obaveze`, `frontend/src/features/predmeti`, `frontend/src/features/obaveze` |
| 3 | Plan učenja (algoritam, generisanje, prikaz, štikliranje) | `backend/src/features/plan`, `frontend/src/features/plan` |

Deljena mesta (`backend/src/index.js`, `backend/src/db.js`, `frontend/src/App.jsx`, `frontend/src/api/client.js`) — svako dodaje samo po jednu liniju (montiranje rute / stranice).

## Struktura foldera (detaljno)
```
backend/src/
  index.js               # app, CORS, JSON, montira rute
  db.js                  # konekcija + izvršava database/schema.sql
  middleware/auth.js     # proverava JWT, postavlja req.korisnikId
  features/
    auth/      routes.js, service.js
    predmeti/  routes.js, service.js
    obaveze/   routes.js, service.js
    plan/      routes.js, service.js, algoritam.js
frontend/src/
  App.jsx                # rute, zaštićene rute
  api/client.js          # fetch wrapper, dodaje Authorization header
  context/AuthContext.jsx
  components/            # Layout, Navbar, zajednički UI elementi
  features/
    auth/      LoginPage.jsx, RegisterPage.jsx
    predmeti/  PredmetiPage.jsx, PredmetForma.jsx
    obaveze/   ObavezeLista.jsx, ObavezaForma.jsx
    plan/      PlanPage.jsx
```

## Model podataka
Vidi `database/schema.sql`.
- **korisnik** — nalog; `max_sati_dnevno` koristi algoritam plana
- **predmet** — pripada korisniku
- **obaveza** — pripada predmetu (ispit, kolokvijum, projekat, domaći); ima rok, procenu sati i prioritet
- **plan_stavka** — blok učenja: koja obaveza, kog dana, koliko sati, da li je završeno

## Algoritam plana (`backend/src/features/plan/algoritam.js`)
Čista funkcija `(obaveze, maxSatiDnevno, danas) → { stavke, upozorenja }`:
1. Nezavršene obaveze sa rokom ≥ danas; preostali sati = `procena_sati − sati iz završenih stavki`.
2. Sortiranje po roku (Earliest Deadline First), pa po prioritetu.
3. Raspoređivanje u blokovima od 1h po danima od danas do `rok − 1`, round-robin, uz poštovanje `max_sati_dnevno`.
4. Ako ne stane → upozorenje „nedovoljno vremena" za tu obavezu.
5. `POST /api/plan/generisi` u transakciji briše buduće nezavršene stavke i upisuje nove.

## Ključne odluke
- JWT se čuva u `localStorage`, važi 7 dana, bez refresh tokena.
- Svaki upit filtrira po `req.korisnikId` — korisnik vidi samo svoje podatke.
- Plan pravi deterministički algoritam, ne AI (pouzdano za demo, bez API ključeva).
- Bez ORM-a i biblioteka za state — čist SQL i React state/context.
- Dok auth nije gotov, middleware privremeno postavlja `req.korisnikId = 1` (demo korisnik iz seed-a).

## Git tok
`main` (predaja) ← `dev` (integracija) ← `feat/auth`, `feat/predmeti-obaveze`, `feat/plan`.

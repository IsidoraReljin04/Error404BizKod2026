# CLAUDE.md — memorija projekta

> Claude ovaj fajl čita na početku svake sesije. Držite ga kratkim i tačnim.
> Sve u [ZAGRADAMA] popunjava Lead u prvom satu.

## O projektu
- **Naziv:** [NAZIV]
- **Problem koji rešavamo:** [jedna rečenica]
- **Korisnik:** [ko koristi aplikaciju]
- Detalji: @docs/IDEJA.md · Arhitektura: @docs/ARHITEKTURA.md · API ugovor: @docs/API.md

## Kontekst
Ovo je takmičarski projekat (BizKod, 12 sati, tim od 3 studenta).
Prioritet je **radni MVP i demo**, ne savršena arhitektura.
Biraj najjednostavnije rešenje koje radi. Ne dodaj biblioteke bez potrebe.

## Tehnologije
- Frontend: React + Vite + Tailwind, react-router-dom
- Backend: Node.js + Express, bcryptjs, jsonwebtoken, dotenv
- Baza: SQLite (better-sqlite3), čist SQL bez ORM-a

## Komande
```
# backend (http://localhost:3000/api)
cd backend && npm install && npm run dev
# frontend (http://localhost:5173)
cd frontend && npm install && npm run dev
# baza: backend/src/db.js izvršava database/schema.sql pri pokretanju; seed.sql ručno za demo
```

## Struktura — podela po feature-ima (detalji u docs/ARHITEKTURA.md)
Svaka osoba radi ceo feature (baza → API → UI) u svojim folderima:
- **Osoba 1 (Lead) — nalozi:** `backend/src/features/auth`, `backend/src/middleware`, `frontend/src/features/auth`, `frontend/src/context`
- **Osoba 2 — predmeti i obaveze:** `backend/src/features/predmeti`, `backend/src/features/obaveze`, `frontend/src/features/predmeti`, `frontend/src/features/obaveze`
- **Osoba 3 — plan učenja:** `backend/src/features/plan`, `frontend/src/features/plan`
- **Deljeno (samo dodavanje jedne linije):** `backend/src/index.js`, `backend/src/db.js`, `frontend/src/App.jsx`, `frontend/src/api/client.js`
- `database/` — šema i test podaci (vlasnik: Lead)
- `docs/` — dokumentacija; `docs/API.md` je ugovor između frontenda i backenda
- Svaki SQL upit filtrira po `req.korisnikId` — korisnik vidi samo svoje podatke.

## Pravila
- Ne menjaj `docs/API.md` bez eksplicitnog odobrenja — ako endpoint mora da se promeni, pitaj.
- Radi samo u folderu koji pripada zadatku; ako moraš da diraš drugi folder, pitaj.
- Nikad ne upisuj tajne/ključeve u kod — koristi `.env` (primer u `.env.example`).
- Posle izmene reci kako da se ručno testira.
- Commit poruke na srpskom, kratko i opisno (npr. "Dodat endpoint za rezervacije").
- Tekst u UI-ju je na srpskom.

## Poznate zamke
<!-- Kad Claude ponovi istu grešku, dopišite ovde pravilo. -->
- [...]

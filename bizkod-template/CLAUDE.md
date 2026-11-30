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
- Frontend: [npr. React + Vite + Tailwind]
- Backend: [npr. Node.js + Express / Python + FastAPI]
- Baza: [npr. SQLite]

## Komande
```
# backend
[cd backend && npm install && npm run dev]
# frontend
[cd frontend && npm install && npm run dev]
# baza (inicijalizacija)
[...]
```

## Struktura
- `frontend/` — UI (vlasnik: [ime])
- `backend/` — API i logika (vlasnik: [ime])
- `database/` — šema i test podaci (vlasnik: Lead)
- `docs/` — dokumentacija; `docs/API.md` je ugovor između frontenda i backenda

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

# API ugovor (frontend ↔ backend)

> **Ovaj fajl je zakon.** Menja ga samo Lead ili uz dogovor celog tima.
> Bazni URL: `http://localhost:3000/api`
> Svi endpointi osim `/health` i `/auth/register`, `/auth/login` zahtevaju header `Authorization: Bearer <token>`.
> Greške su uvek oblika `{ "greska": "Opis greške" }` (400 loš zahtev, 401 nije prijavljen, 404 ne postoji).
> Datumi su stringovi `YYYY-MM-DD`.

## Pregled
| Metoda | Putanja | Opis | Vlasnik | Status |
|---|---|---|---|---|
| GET | `/api/health` | provera da backend radi | Lead | todo |
| POST | `/api/auth/register` | kreiranje naloga | Osoba 1 | todo |
| POST | `/api/auth/login` | prijava | Osoba 1 | todo |
| GET | `/api/auth/me` | trenutni korisnik | Osoba 1 | todo |
| PATCH | `/api/auth/me` | izmena podešavanja (max sati dnevno) | Osoba 1 | todo |
| GET | `/api/predmeti` | lista predmeta | Osoba 2 | todo |
| POST | `/api/predmeti` | novi predmet | Osoba 2 | todo |
| PUT | `/api/predmeti/:id` | izmena predmeta | Osoba 2 | todo |
| DELETE | `/api/predmeti/:id` | brisanje predmeta (i obaveza) | Osoba 2 | todo |
| GET | `/api/predmeti/:id/obaveze` | obaveze na predmetu | Osoba 2 | todo |
| POST | `/api/predmeti/:id/obaveze` | nova obaveza na predmetu | Osoba 2 | todo |
| GET | `/api/obaveze` | sve obaveze korisnika, sortirane po roku | Osoba 2 | todo |
| PUT | `/api/obaveze/:id` | izmena obaveze | Osoba 2 | todo |
| DELETE | `/api/obaveze/:id` | brisanje obaveze | Osoba 2 | todo |
| POST | `/api/plan/generisi` | (re)generiše plan učenja | Osoba 3 | todo |
| GET | `/api/plan` | stavke plana u opsegu datuma | Osoba 3 | todo |
| PATCH | `/api/plan/stavke/:id` | štikliranje stavke | Osoba 3 | todo |

---

## GET /api/health
**Odgovor 200**
```json
{ "status": "ok" }
```

---

## Nalozi

### POST /api/auth/register
**Zahtev**
```json
{ "ime": "Ana", "email": "ana@primer.rs", "lozinka": "tajna123" }
```
**Odgovor 201**
```json
{ "token": "eyJ...", "korisnik": { "id": 1, "ime": "Ana", "email": "ana@primer.rs", "max_sati_dnevno": 4 } }
```
**Greška 400** — nedostaje polje, lozinka kraća od 6 znakova, email već postoji.

### POST /api/auth/login
**Zahtev**
```json
{ "email": "ana@primer.rs", "lozinka": "tajna123" }
```
**Odgovor 200** — isto kao register.
**Greška 401** — `{ "greska": "Pogrešan email ili lozinka" }`

### GET /api/auth/me
**Odgovor 200**
```json
{ "id": 1, "ime": "Ana", "email": "ana@primer.rs", "max_sati_dnevno": 4 }
```

### PATCH /api/auth/me
**Zahtev**
```json
{ "max_sati_dnevno": 5 }
```
**Odgovor 200** — ažuriran korisnik (kao GET /me).

---

## Predmeti

### Objekat predmet
```json
{ "id": 1, "naziv": "Baze podataka", "espb": 6, "boja": "#3b82f6", "broj_obaveza": 2 }
```

### GET /api/predmeti
**Odgovor 200** — niz predmeta.

### POST /api/predmeti
**Zahtev**
```json
{ "naziv": "Baze podataka", "espb": 6, "boja": "#3b82f6" }
```
`espb` i `boja` su opcioni. **Odgovor 201** — kreiran predmet.

### PUT /api/predmeti/:id
**Zahtev** — ista polja kao POST. **Odgovor 200** — ažuriran predmet.

### DELETE /api/predmeti/:id
**Odgovor 204** — bez tela. Brišu se i obaveze i stavke plana tog predmeta.

---

## Obaveze

### Objekat obaveza
```json
{
  "id": 1,
  "predmet_id": 1,
  "predmet_naziv": "Baze podataka",
  "naziv": "Kolokvijum 1",
  "tip": "kolokvijum",
  "rok": "2026-12-15",
  "procena_sati": 10,
  "prioritet": 2,
  "zavrsena": false
}
```
`tip`: `ispit` | `kolokvijum` | `projekat` | `domaci`. `prioritet`: 1 (nizak) – 3 (visok).

### GET /api/predmeti/:id/obaveze
**Odgovor 200** — niz obaveza predmeta, sortiran po roku.

### POST /api/predmeti/:id/obaveze
**Zahtev**
```json
{ "naziv": "Kolokvijum 1", "tip": "kolokvijum", "rok": "2026-12-15", "procena_sati": 10, "prioritet": 2 }
```
**Odgovor 201** — kreirana obaveza.

### GET /api/obaveze
Query: `?predstojece=1` — samo nezavršene sa rokom ≥ danas.
**Odgovor 200** — niz obaveza svih predmeta korisnika, sortiran po roku.

### PUT /api/obaveze/:id
**Zahtev** — ista polja kao POST, plus opciono `"zavrsena": true`. **Odgovor 200** — ažurirana obaveza.

### DELETE /api/obaveze/:id
**Odgovor 204** — bez tela.

---

## Plan učenja

### Objekat stavka plana
```json
{
  "id": 10,
  "obaveza_id": 1,
  "obaveza_naziv": "Kolokvijum 1",
  "predmet_naziv": "Baze podataka",
  "boja": "#3b82f6",
  "datum": "2026-12-05",
  "sati": 2,
  "zavrseno": false
}
```

### POST /api/plan/generisi
Briše buduće nezavršene stavke i pravi nove prema algoritmu (vidi `ARHITEKTURA.md`).
**Zahtev** — prazno telo.
**Odgovor 200**
```json
{
  "stavke": [ { "id": 10, "obaveza_id": 1, "datum": "2026-12-05", "sati": 2, "zavrseno": false } ],
  "upozorenja": [ { "obaveza_id": 3, "poruka": "Nedovoljno vremena — nedostaje 4h do roka" } ]
}
```

### GET /api/plan
Query: `?od=2026-12-04&do=2026-12-11` (podrazumevano: danas + 7 dana).
**Odgovor 200** — niz stavki sortiran po datumu.

### PATCH /api/plan/stavke/:id
**Zahtev**
```json
{ "zavrseno": true }
```
**Odgovor 200** — ažurirana stavka.

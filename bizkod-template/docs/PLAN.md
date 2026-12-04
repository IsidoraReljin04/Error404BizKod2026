# Plan zadataka

> Status: `todo` · `u toku` · `gotovo` · `blokirano`
> Zadatak treba da bude mali (30–90 min). Veći zadatak → podeliti.

| # | Zadatak | Ko | Grana | Status |
|---|---|---|---|---|
| 0 | Skelet (Vite + Express), db.js, health, client.js, Layout, rute | Osoba 1 (Lead) | dev | todo |
| 1 | Backend: register/login/me, bcrypt, JWT middleware | Osoba 1 | feat/auth | todo |
| 2 | Frontend: Login/Register stranice, AuthContext, zaštićene rute | Osoba 1 | feat/auth | todo |
| 3 | Backend: CRUD predmeta | Osoba 2 | feat/predmeti-obaveze | todo |
| 4 | Backend: CRUD obaveza + GET /obaveze | Osoba 2 | feat/predmeti-obaveze | todo |
| 5 | Frontend: lista predmeta + forma | Osoba 2 | feat/predmeti-obaveze | todo |
| 6 | Frontend: obaveze po predmetu + forma | Osoba 2 | feat/predmeti-obaveze | todo |
| 7 | Algoritam plana (čista funkcija) + ručni test nad seed podacima | Osoba 3 | feat/plan | todo |
| 8 | Backend: /plan/generisi, GET /plan, PATCH stavke | Osoba 3 | feat/plan | todo |
| 9 | Frontend: PlanPage — prikaz po danima, štikliranje, upozorenja | Osoba 3 | feat/plan | todo |
| 10 | Podešavanje max sati dnevno (PATCH /auth/me) | Osoba 1 | feat/auth | todo |
| 11 | Dashboard: predstojeće obaveze + današnji plan | Osoba 2 / 3 | dev | todo |

Dok auth nije gotov: middleware postavlja `req.korisnikId = 1`, front koristi mock podatke iz `docs/API.md`.

## Kontrolne tačke
- [ ] **4:30** — Integracija #1: nalog → predmet → obaveza → generisan plan (makar ružno)
- [ ] **7:30** — Integracija #2: sve MVP funkcije rade
- [ ] **9:30** — Feature freeze
- [ ] **11:30** — Predaja spremna (`/predaja`)

# API ugovor (frontend ↔ backend)

> **Ovaj fajl je zakon.** Menja ga samo Lead ili uz dogovor celog tima.
> Bazni URL: `http://localhost:3000/api`

## Pregled
| Metoda | Putanja | Opis | Status |
|---|---|---|---|
| GET | `/api/health` | provera da backend radi | gotovo |
| | | | |

---

## GET /api/health
**Odgovor 200**
```json
{ "status": "ok" }
```

---

## [PRIMER] POST /api/stavke
**Zahtev**
```json
{ "naziv": "string", "kolicina": 1 }
```
**Odgovor 201**
```json
{ "id": 1, "naziv": "string", "kolicina": 1 }
```
**Greška 400**
```json
{ "greska": "Opis greške" }
```

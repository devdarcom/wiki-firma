---
name: decision-log-format
description: Dokładny format wpisu w decision logu (02-Decyzje/). Ładowany biernie przez librarian i wywoływany jawnie przez skill new-decision. Nie jest samodzielnym slash commandem.
---

# Format decision logu

Każda decyzja biznesowa lub procesowa to osobna notatka w `vault/02-Decyzje/`, nigdy proza rozsiana po innych plikach.

## Nazwa pliku

`RRRR-MM-DD-krotki-opis-decyzji.md` (np. `2026-03-12-zmiana-dostawcy-hostingu.md`). Data w decision logu jest częścią tożsamości wpisu (chronologia decyzji ma znaczenie), w odróżnieniu od reszty wiki, gdzie data idzie tylko do frontmattera.

## Szablon

```markdown
---
tags: [decyzja, <domena>]
created: RRRR-MM-DD
status: aktywna | zrewidowana | wycofana
---

# <Tytuł decyzji jednym zdaniem>

## Kontekst
Co się działo, jaki problem/okazja wywołały potrzebę decyzji. Linkuj do notatek źródłowych `[[...]]`.

## Rozważane opcje
1. **Opcja A** — krótki opis, plusy/minusy
2. **Opcja B** — krótki opis, plusy/minusy
(jeśli była jedna oczywista opcja, ta sekcja może być krótka — nie wymyślaj alternatyw na siłę)

## Decyzja
Co dokładnie zostało zdecydowane. Jedno-dwa zdania, jednoznacznie.

## Kto i kiedy
Kto podjął/zatwierdził decyzję, data.

## Skutki
Co się zmieniło w wyniku decyzji. Ta sekcja jest **żywa** — dopisuj do niej w miarę jak skutki się materializują, nie twórz nowej notatki na "efekty decyzji X".

## Powiązane
- [[MOC-Decyzje]]
- inne powiązane notatki/decyzje
```

## Zasady

- **Nigdy nie nadpisuj sekcji "Decyzja".** Jeśli decyzja została później zmieniona, ustaw `status: zrewidowana`, dopisz nową notatkę decyzji z linkiem `[[stara-decyzja]]` w Kontekście, i zaktualizuj `status: wycofana` na starej.
- Każdy wpis musi linkować z `MOC-Decyzje` — `new-decision` i `librarian` odpowiadają za dopisanie linku.
- Jeśli decyzja dotyczy konkretnego klienta/produktu/procesu, dodaj wzajemny link z odpowiedniej notatki encji do decyzji (nie tylko z MOC).

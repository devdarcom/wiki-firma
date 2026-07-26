---
name: weekly-review
description: Cotygodniowy przeglad Inboxu i wiki - przetwarza zalegle zrodla, aktualizuje MOC-i, szuka duplikatow i osieroconych notatek. Wywolaj jako /weekly-review. Uzyj tez gdy uzytkownik mowi "co tydzien", "przeglad tygodniowy", "co sie zebralo w Inboxie".
---

# /weekly-review — cotygodniowy przegląd

Rytm utrzymania (patrz `CLAUDE.md` sekcja "rytm" i `CLAUDE.local.md`). Rola `librarian`.

## Zakres (w tej kolejności)

1. **Inbox.** Wypisz wszystko, co zalega w `99-Inbox/` i jeszcze nie ma `processed:` we frontmatterze / nie zostało przeniesione. Dla każdego elementu: uruchom logikę z `import` (nie duplikuj tu tej logiki, po prostu ją zastosuj element po elemencie).
2. **Duplikaty.** Przeszukaj notatki dodane/zmienione w tym tygodniu (patrz `vault/log.md` za ostatnie 7 dni) pod kątem tematycznego pokrywania się z istniejącymi notatkami. Jeśli znajdziesz duplikat: zaproponuj scalenie, nie scalaj automatycznie bez potwierdzenia jeśli obie notatki mają już istotną, różną treść.
3. **Notatki-sieroty.** Zastosuj procedurę z `moc-maintenance` — znajdź notatki bez linków przychodzących z żadnego MOC. Zaproponuj dopisanie linku albo scalenie/usunięcie.
4. **Aktualność MOC-ów.** Sprawdź, czy MOC-i tematyczne i `MOC-Glowna.md` odzwierciedlają to, co faktycznie powstało w tym tygodniu.

## Format podsumowania dla człowieka

Zwięzłe podsumowanie na końcu, nie w trakcie każdego kroku:

```
Przegląd tygodniowy [data]:
- Przetworzono z Inboxu: N źródeł ([[lista]])
- Nowe notatki: N ([[lista]])
- Zaktualizowane notatki: N ([[lista]])
- Znalezione duplikaty (do decyzji): ...
- Naprawione/zgłoszone sieroty: ...
```

## Log

Dopisz zbiorczy wpis do `vault/log.md`:
```
## [RRRR-MM-DD] review | Przegląd tygodniowy
```
z krótkim odniesieniem do powyższego podsumowania (nie kopiuj całego podsumowania do logu — jedno-dwa zdania wystarczą, szczegóły są w historii commitów/rozmowy).

## Kiedy eskalować do `/find-gaps` zamiast robić to tutaj

Sprzeczności między notatkami, dane wyraźnie nieaktualne (np. sprzed dawna a rynek/produkt się zmienił), oraz brakujące notatki dla ważnych, wielokrotnie wspominanych pojęć — to zakres `/find-gaps`, nie `/weekly-review`. Jeśli natrafisz na coś z tej kategorii w trakcie przeglądu, odnotuj to zamiast próbować naprawić od razu, i wspomnij człowiekowi, że warto puścić `/find-gaps`.

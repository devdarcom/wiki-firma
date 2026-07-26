---
name: find-gaps
description: Miesieczny audyt wiki - szuka sprzecznosci, nieaktualnych tresci, brakujacych notatek i luk w cross-referencjach. Wywolaj jako /find-gaps. Uzyj tez gdy uzytkownik mowi "audyt wiki", "co jest nieaktualne", "sprawdz spojnosc bazy wiedzy".
---

# /find-gaps — audyt luk i sprzeczności

Rytm: cyklicznie, domyślnie raz w miesiącu (patrz `CLAUDE.local.md`). Rola `auditor`. To głębszy, wolniejszy przegląd niż `/weekly-review` — obejmuje całe `vault/`, nie tylko zmiany z ostatniego tygodnia.

## Co sprawdzać

1. **Sprzeczności między notatkami.** Dwie notatki twierdzące coś wzajemnie wykluczającego o tym samym fakcie (np. dwie różne wersje procesu, dwie różne daty tego samego wydarzenia). Nie rozstrzygaj sam, które twierdzenie jest prawdziwe — oznacz obie i zgłoś do weryfikacji człowiekowi.
2. **Treści nieaktualne.** Notatki, które nowsze źródła (sprawdź `vault/log.md` i daty w frontmatterze) najwyraźniej unieważniły, ale nikt tego nie odnotował. Przykład: notatka o produkcie z 6 miesięcy temu, podczas gdy nowsza decyzja zmieniła jego specyfikację.
3. **Notatki-sieroty.** Zastosuj procedurę z `moc-maintenance` na całym vault, nie tylko na świeżych zmianach.
4. **Brakujące notatki dla ważnych pojęć.** Jeśli jakieś pojęcie/osoba/klient jest wspominane w wielu notatkach jako link `[[coś]]`, ale notatka `coś.md` nie istnieje (broken link) albo istnieje tylko jako wzmianka bez własnej treści — zgłoś jako kandydata do własnej notatki.
5. **Brakujące cross-referencje.** Dwie notatki opisujące powiązane fakty (np. decyzja i proces, którego ta decyzja dotyczy), które nie linkują do siebie nawzajem.
6. **Luki danych, które można wypełnić web searchem.** Jeśli któryś temat (np. `06-Rynek-Konkurencja`) wyraźnie ucierpiał na braku świeżych danych, zaproponuj konkretne zapytania do wyszukania, zamiast ogólnikowego "warto zaktualizować".

## Format raportu

Nie naprawiaj wszystkiego automatycznie — `/find-gaps` to **raport do przeglądu przez człowieka**, nie autonomiczna korekta całego vault. Wyjątek: trywialne, jednoznaczne poprawki (np. literówka w linku, oczywisty martwy link do przeniesionego pliku) można naprawić od razu i wypisać w raporcie jako "naprawiono automatycznie".

```markdown
# Audyt wiki — RRRR-MM-DD

## Sprzeczności
- [[notatka-a]] vs [[notatka-b]]: <opis sprzeczności>

## Nieaktualne
- [[notatka]]: <dlaczego prawdopodobnie nieaktualna, co ją unieważniło>

## Sieroty
- [[notatka]]: brak linków przychodzących

## Brakujące notatki
- "<pojęcie>" wspomniane w N notatkach, brak własnej strony

## Brakujące cross-referencje
- [[a]] i [[b]] powinny się linkować

## Sugerowane kolejne kroki
- <konkretne pytania/źródła do doszukania>
```

## Log

```
## [RRRR-MM-DD] audit | Audyt wiki — N sprzeczności, N sierot, N nieaktualnych
```

Zapisz pełny raport jako notatkę w `vault/02-Decyzje/../` — nie, raport audytu to nie decyzja. Zapisz go jako `vault/00-MOC/_audyty/RRRR-MM-DD-audyt.md` (utwórz folder `_audyty` przy pierwszym użyciu), żeby historia audytów była przeszukiwalna, i zalinkuj z `MOC-Glowna.md` sekcję "Ostatnie audyty".

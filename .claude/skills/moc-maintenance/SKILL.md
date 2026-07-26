---
name: moc-maintenance
description: Zasady utrzymania Maps of Content i głównego indeksu wiki. Ładowany biernie przez librarian i auditor. Nie jest samodzielnym slash commandem.
---

# Utrzymanie MOC-ów i indeksu

## Rola MOC-a

MOC (Map of Content) to hub nawigacyjny — lista linków do notatek w danej domenie, z krótkim komentarzem przy każdym linku wyjaśniającym, dlaczego notatka tam jest. MOC to *nie* miejsce na treść samą w sobie — jeśli MOC zaczyna zawierać długie akapity wyjaśnień, ten fragment prawdopodobnie powinien być osobną notatką.

`00-MOC/MOC-Glowna.md` jest punktem wejścia (odpowiednik `index.md` z ogólnej metodyki wiki): katalog wszystkiego istotnego, pogrupowany wg domeny, z jednozdaniowym opisem przy każdej pozycji. To pierwszy plik czytany przy odpowiadaniu na dowolne pytanie o firmę.

## Kiedy aktualizować

- Po każdym imporcie (`/import`) — jeśli powstała nowa notatka lub istniejąca zmieniła temat na tyle, że jej opis na MOC jest nieaktualny.
- Po `/weekly-review` — przegląd wszystkich MOC-ów pod kątem sierot i duplikatów.
- Po `/new-decision` — dopisanie do `MOC-Decyzje`.

## Checklist przy aktualizacji

1. Czy nowa/zmieniona notatka pojawia się na **co najmniej jednym** MOC-u? Jeśli nie — dopisz.
2. Czy notatka pasuje też do innego MOC-a niż oczywisty (np. proces dot. osoby → `MOC-Procesy` i `MOC-Ludzie-Role`)? Wielokrotne występowanie jest normalne i pożądane.
3. Czy opis przy linku wciąż trafnie streszcza notatkę po ostatniej zmianie?
4. Czy `MOC-Glowna.md` odzwierciedla zmiany na MOC-ach tematycznych (nowa sekcja/domena)?

## Wykrywanie sierot

Notatka-sierota = brak linków przychodzących z żadnego MOC-u ani z żadnej innej notatki. `librarian` (w ramach `/weekly-review`) i `auditor` (w ramach `/find-gaps`) mają je wyszukiwać: przejrzyj pliki w `vault/0X-*/`, sprawdź czy nazwa/link do pliku występuje gdziekolwiek indziej w vault. Jeśli nie — zaproponuj człowiekowi albo dopisanie linku z właściwego MOC, albo usunięcie/scalenie notatki, jeśli okazała się zbędna.

## log.md

Każda istotna aktualizacja MOC-ów (nie każda kosmetyczna zmiana) dostaje wpis w `vault/log.md`:

```
## [RRRR-MM-DD] review | Aktualizacja MOC-Procesy po imporcie 3 SOP-ów
```

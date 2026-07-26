---
name: new-decision
description: Zapisuje nowa decyzje biznesowa/procesowa do decision logu w formacie z decision-log-format. Wywolaj jako /new-decision. Uzyj tez gdy uzytkownik mowi "podjelismy decyzje o...", "zdecydowalismy ze...", "chce to zapisac jako decyzje".
---

# /new-decision — wpis do decision logu

## Kiedy używać

Zawsze, gdy w rozmowie pojawia się decyzja biznesowa/procesowa (nie: pojedynczy fakt, nie: opis procesu). Rozróżnienie: "Zmieniliśmy dostawcę hostingu, bo stary miał częste awarie" → decyzja. "Nasz proces onboardingu wygląda tak: krok 1, krok 2..." → to `01-Procesy`, nie decyzja.

## Workflow

1. Załaduj `decision-log-format` (jeśli nie jest już w kontekście) i użyj dokładnie tego szablonu — nie improwizuj własnego formatu.
2. Dopytaj o brakujące pola zamiast zgadywać: kontekst, rozważane opcje (jeśli były), kto podjął decyzję, kiedy. Jedno pytanie na raz, nie formularz.
3. Sprawdź, czy nie istnieje już powiązana/wcześniejsza decyzja na ten temat w `02-Decyzje/` — jeśli tak, ta nowa notatka powinna ją linkować i, jeśli to rewizja, oznaczyć starą jako `status: zrewidowana`/`wycofana` (nigdy nie edytuj treści starej decyzji wstecznie).
4. Utwórz plik `vault/02-Decyzje/RRRR-MM-DD-krotki-opis.md` wg szablonu.
5. Dopisz link do `00-MOC/MOC-Decyzje.md`.
6. Jeśli decyzja dotyczy konkretnej encji (klient, produkt, osoba) — dodaj wzajemny link z notatki tej encji.
7. Wpis do `vault/log.md`:
   ```
   ## [RRRR-MM-DD] decision | <Tytuł decyzji>
   ```
8. Pokaż użytkownikowi utworzoną notatkę do akceptacji przed uznaniem zadania za zakończone — decyzje to najbardziej wrażliwa kategoria wiedzy w firmie, nie zgadywaj treści bez potwierdzenia.

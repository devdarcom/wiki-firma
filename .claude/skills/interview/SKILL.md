---
name: interview
description: Asysta w przepisywaniu wywiadow (transkrypty lub notatki z rozmowy) na strukturalne notatki wiki - dla wiedzy, ktora istnieje tylko "w glowach ludzi". Wywolaj jako /interview. Uzyj tez gdy uzytkownik mowi "mam transkrypt rozmowy", "przeprowadzilem wywiad z...", "chce spisac co wie X o Y".
---

# /interview — przepisywanie wiedzy z głów ludzi

Trzeci typ źródła obok dokumentów i maili/czatów (patrz `CLAUDE.md` sekcja Ingest): wiedza, która nigdy nie została zapisana, tylko istnieje w głowie konkretnej osoby. Jakość tego źródła jest inna — mniej ustrukturyzowana, więcej niejednoznaczności, większe ryzyko błędnego zapamiętania — workflow musi to odzwierciedlać.

## Wejście

- Gotowy transkrypt tekstowy (najczęstszy przypadek) — wklejony albo plik w `99-Inbox/`.
- Notatki własne użytkownika z rozmowy, niekoniecznie pełny zapis.
- Nagranie audio: ten skill **nie transkrybuje** audio samodzielnie. Jeśli użytkownik ma plik audio, poproś o transkrypt (np. z dedykowanego narzędzia) albo o to, żeby streścił rozmowę na żywo w czacie — nie zgaduj treści nagrania, którego nie możesz odsłuchać.

## Workflow

1. Przeczytaj cały transkrypt/notatkę przed rozpoczęciem pisania czegokolwiek.
2. Zidentyfikuj dyskretne jednostki wiedzy: procesy, decyzje historyczne, relacje z klientami, wiedza techniczna, opinie/oceny (te ostatnie oznacz wyraźnie jako opinię rozmówcy, nie fakt firmowy).
3. Dla każdej jednostki zaproponuj, gdzie w wiki powinna trafić (`01-Procesy`, `02-Decyzje`, itd.) — trzymaj się `note-atomicity`, nie twórz jednej wielkiej notatki "wywiad z Anią".
4. **Oznaczaj niepewność w miejscu, nie na końcu.** Gdziekolwiek rozmówca był niepewny, sprzeczny sam ze sobą, albo temat wymaga potwierdzenia z inną osobą — wstaw `<!-- TODO: do weryfikacji — [krótki opis wątpliwości] -->` bezpośrednio przy tym fragmencie notatki. To jest kluczowa różnica względem `/import`: transkrypty wywiadów mają wyższy odsetek niepewności i trzeba to widać w tekście, nie tylko w podsumowaniu na końcu.
5. Zachowaj referencję źródłową w notatce (kto, kiedy, ewentualnie link do pliku transkryptu) — podobnie jak przy mailach/czatach, ale tu szczególnie ważne, bo to jedyny ślad "skąd to wiemy".
6. Zaktualizuj MOC-i dotknięte nowymi/zmienionymi notatkami.
7. Log:
   ```
   ## [RRRR-MM-DD] import | Wywiad z <osoba> — <temat>
   ```

## Po przepisaniu

Podsumuj człowiekowi: ile notatek powstało/zaktualizowano, i **wypunktuj wszystkie miejsca oznaczone jako do weryfikacji** — to jest najważniejsza część wyniku tego skilla, łatwo ją przeoczyć w długiej odpowiedzi.

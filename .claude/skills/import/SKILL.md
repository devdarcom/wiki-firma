---
name: import
description: Przetwarza surowe źródła z 99-Inbox (lub wskazane wprost przez użytkownika) na notatki w wiki - konwersja, ekstrakcja faktów, linkowanie, aktualizacja MOC. Wywołaj jako /import. Użyj też gdy użytkownik mówi "wrzuciłem coś do Inboxu", "przetwórz te pliki", "mam nowy dokument/mail/transkrypt".
---

# /import — przetwarzanie źródeł do wiki

Realizuje operację "Ingest" z filozofii frameworku: źródło surowe nie jest tylko indeksowane, jest **czytane, integrowane i łączone** z tym, co wiki już wie.

## Przed importem: sprawdź poufność

Zajrzyj do `CLAUDE.local.md` → `restricted_folders`. Jeśli źródło pochodzi z folderu/kategorii na tej liście, **zatrzymaj się** i zapytaj użytkownika wprost o zgodę na przetworzenie tej konkretnej rzeczy, zanim cokolwiek przeczytasz do końca. Nie zakładaj automatycznej zgody.

## Rozpoznaj typ źródła

1. **Dokument** (Word/PDF/Excel/tekst) w `99-Inbox/` → konwersja na markdown, ekstrakcja faktów.
2. **Mail/czat** (eksport Slack/Teams, mbox) → odfiltruj szum (powitania, potwierdzenia, small talk), wyciągnij tylko decyzje/ustalenia/fakty. Zachowaj link/referencję do oryginalnego wątku (np. permalink Slacka albo nazwa pliku źródłowego + data), żeby można było wrócić do kontekstu.
3. **Transkrypt wywiadu** → to nie jest ten skill, przekieruj do `interview` (agent `interviewer`), który ma dedykowany workflow dla niepewności i weryfikacji.

## Tryb pracy: pojedynczo vs wsadowo

Domyślnie: **jedno źródło na raz**, z pokazaniem człowiekowi co się zmieniło przed przejściem do kolejnego. Sprawdź `CLAUDE.local.md`, czy użytkownik nie wybrał trybu wsadowego z mniejszym nadzorem — jeśli tak, przetwarzaj partiami, ale i tak podsumuj zbiorczo na końcu, co powstało/zmieniło się.

## Pipeline dla jednego źródła

1. Przeczytaj źródło w całości.
2. Krótko (2-4 zdania) streść człowiekowi kluczowe wnioski/fakty, zanim zaczniesz pisać do wiki — to moment na dialog, nie tylko informacja.
3. Zidentyfikuj, które istniejące notatki są tym dotknięte: encje (klient, osoba, produkt), procesy, decyzje. Użyj `00-MOC/MOC-Glowna.md` i MOC-ów tematycznych, żeby się zorientować, co już istnieje, zamiast zgadywać.
4. Dla każdej dotkniętej notatki: zaktualizuj ją (nie twórz duplikatu, jeśli temat już ma notatkę — patrz `note-atomicity`). Jeśli nowa informacja **zaprzecza** starej: nie nadpisuj cicho, dodaj widoczne oznaczenie sprzeczności i zostaw obie wersje faktu do ludzkiej weryfikacji.
5. Utwórz nowe notatki tam, gdzie temat faktycznie jest nowy.
6. Zaktualizuj MOC-i dotknięte zmianą (patrz `moc-maintenance`).
7. Dopisz wpis do `vault/log.md`:
   ```
   ## [RRRR-MM-DD] import | <Tytuł źródła>
   Źródło: <plik/link>. Dotknięte notatki: [[a]], [[b]], [[c]]. Nowe notatki: [[d]].
   ```
8. Przenieś/oznacz źródło w `99-Inbox/` jako przetworzone (np. przenieś do `99-Inbox/_przetworzone/` albo dopisz frontmatter `processed: RRRR-MM-DD` — wybierz konwencję i trzymaj się jej konsekwentnie w danym repo).
9. Pokaż człowiekowi zwięzłe podsumowanie: co powstało, co zaktualizowano, gdzie są sprzeczności do sprawdzenia.

## Wielkość zmiany jest normalna

Jedno źródło może dotknąć 10-15 plików w wiki. To nie jest sygnał, że coś poszło źle — to jest cały sens integracji zamiast prostego indeksowania. Nie ograniczaj się sztucznie do "jednej notatki na źródło".

## Po imporcie

Jeśli w trakcie importu natrafiono na fakt niepewny/niepełny — oznacz `<!-- TODO: do weryfikacji -->` bezpośrednio w notatce, zamiast pomijać albo zgadywać.

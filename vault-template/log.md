# Log

Chronologiczny, append-only zapis działań na wiki: importy, przeglądy, audyty, decyzje. Każdy wpis zaczyna się od `## [RRRR-MM-DD] typ | Tytuł`, gdzie `typ` ∈ `{import, query, review, audit, decision}`. Nie edytuj wcześniejszych wpisów — dopisuj nowe na końcu.

Szybki podgląd ostatnich wpisów: `grep "^## \[" vault/log.md | tail -5`

---

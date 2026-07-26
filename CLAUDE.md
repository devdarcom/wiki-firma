# Knowledge Tree Framework — reguły rdzenia

> Ten plik jest częścią **silnika** frameworku (`.claude/`). Jest wersjonowany razem z frameworkiem i aktualizowany przez `git pull`/`git subtree` z repo-upstream. Reguły specyficzne dla konkretnej firmy żyją w `CLAUDE.local.md` (generowanym przez `/setup`) — ten plik nigdy nie jest nadpisywany przez aktualizację frameworku.

## Czym jest ten projekt

To nie jest RAG. Nie indeksujemy dokumentów, żeby je odpytywać w locie i za każdym razem od nowa składać odpowiedź z fragmentów. Budujemy **trwały, kumulujący się artefakt** — wiki firmowe w Obsidianie, które Claude Code odczytuje, pisze i utrzymuje w spójności. Wiedza raz zintegrowana zostaje zintegrowana: cross-referencje już istnieją, sprzeczności już są oflagowane, synteza już odzwierciedla wszystko, co dotąd wiadomo.

Trzy warstwy:

- **Źródła surowe** (`99-Inbox/` przed przetworzeniem, oraz to, co użytkownik wklei/podeśle) — nietykalne, punkt prawdy.
- **Wiki** (`vault/00-MOC/`, `01-Procesy/` … `06-Rynek-Konkurencja/`) — notatki generowane i utrzymywane przez Claude'a. Człowiek czyta i zatwierdza, Claude pisze.
- **Schema** — ten plik + `CLAUDE.local.md` + skille. Definiuje konwencje i workflow. Współewoluuje z firmą — jeśli coś nie działa, aktualizuj te pliki, nie omijaj ich.

## Filozofia pracy

1. **Append-first, refine later.** Surowa wiedza zawsze najpierw ląduje w `99-Inbox/`. Sprzątanie, tagowanie, linkowanie do MOC — to osobny krok, nie warunek wstępny wpisania czegokolwiek.
2. **Human-in-the-loop, nie autopilot.** Claude proponuje: podsumowania, linki, tagi, aktualizacje MOC. Człowiek zatwierdza i edytuje. Nigdy nie commituj masowych zmian w wiki bez pokazania człowiekowi, co się zmieniło i dlaczego.
3. **Wersjonowanie jak w kodzie.** Każda znacząca zmiana w `vault/` to osobny, opisowy commit. Historia gita ma być czytelnym logiem tego, jak firma myślała w czasie — nie tylko stanem końcowym.
4. **Małe, atomowe notatki + linki.** Jedna notatka = jedna idea/decyzja/proces/encja. Siła jest w grafie połączeń, nie w długości pojedynczego pliku. Zobacz `note-atomicity` skill.
5. **Nic nie znika bez śladu.** Jeśli nowe źródło zaprzecza staremu twierdzeniu, nie nadpisuj cicho — oznacz sprzeczność (`> ⚠️ Sprzeczność z [[stara-notatka]], zweryfikować`) i zostaw decyzję człowiekowi albo wpisz ją do decision logu.

## Struktura repo

```
knowledge-tree-framework/
├── CLAUDE.md                # ten plik — reguły silnika, uniwersalne
├── CLAUDE.local.md          # generowany przez /setup — reguły specyficzne dla firmy
├── .claude/
│   ├── skills/               # /setup, /import, /weekly-review, /new-decision, /find-gaps, /interview + skille bierne
│   └── agents/                # onboarding-guide, librarian, interviewer, auditor
├── vault-template/            # szkielet kopiowany do nowego vaulta (nie edytować ręcznie w produkcji)
├── vault/                     # WIEDZA FIRMY — generowany z vault-template przez scripts/init.sh
└── scripts/init.sh
```

`.claude/` = silnik, uniwersalny. `vault/` = dane firmy, nigdy nie mieszane z silnikiem.

## Struktura wiki (`vault/`)

```
00-MOC/            # Maps of Content — huby nawigacyjne, punkt wejścia do wiedzy
01-Procesy/        # SOP, workflow, onboarding pracowników
02-Decyzje/        # decision log: kontekst → opcje → decyzja → skutki
03-Produkty/       # dokumentacja produktowa/techniczna
04-Klienci/        # wiedza o klientach, kontraktach, historii
05-Ludzie/         # role, kompetencje, mapa ekspertyz
06-Rynek-Konkurencja/
99-Inbox/          # surowy zrzut, jeszcze nieprzetworzony
_templates/        # szablony notatek
```

Dokładny zestaw folderów `0X-*` może się różnić między firmami (branża decyduje) — `/setup` dostosowuje listę i zapisuje wybór w `CLAUDE.local.md`. Numeracja `00`/`99` (MOC-e i Inbox) jest stała we wszystkich instancjach.

**`index.md` vs MOC.** `00-MOC/MOC-Glowna.md` pełni rolę indeksu: katalog wszystkiego co ważne, z linkiem i jednozdaniowym opisem, pogrupowany wg domeny. To pierwszy plik czytany przy odpowiadaniu na pytanie — dopiero z niego Claude wchodzi głębiej w konkretne notatki. MOC-i tematyczne (`MOC-Procesy`, `MOC-Decyzje` itd.) to węższe indeksy per domena. Folder = gdzie plik fizycznie leży; MOC = jak o nim myślimy. Jedna notatka może występować na kilku MOC-ach.

**`log.md`** (`vault/log.md`) to chronologiczny, append-only zapis: co się wydarzyło i kiedy — importy, pytania z istotnymi odpowiedziami zapisanymi do wiki, przeglądy, audyty. Każdy wpis zaczyna się od spójnego prefiksu: `## [YYYY-MM-DD] typ | Tytuł`, gdzie `typ` ∈ `{import, query, review, audit, decision}`. Dzięki temu log jest parsowalny (`grep "^## \[" vault/log.md | tail -5`).

## Konwencje notatek

- **Nazewnictwo plików:** `kebab-case-po-polsku.md` lub krótki opisowy tytuł bez dat w nazwie (data idzie do frontmattera, nie do nazwy pliku) — chyba że to wpis decyzji, patrz `decision-log-format`.
- **Frontmatter YAML** na każdej notatce w wiki (nie w Inboxie): `tags`, `created`, `updated`, `source` (jeśli dotyczy). Umożliwia Dataview i szybkie filtrowanie.
- **Link do co najmniej jednego MOC.** Notatka bez wpisu na żadnym MOC to notatka-sierota — `librarian`/`auditor` mają je wykrywać i naprawiać.
- **Atomowość.** Jedna notatka = jedna idea. Jeśli notatka zaczyna łączyć dwa niezwiązane tematy, rozdziel ją i połącz linkiem. Zobacz `note-atomicity` skill po pełne zasady.
- **Decision log.** Każda decyzja biznesowa/procesowa idzie do `02-Decyzje/` w ustalonym formacie — zobacz `decision-log-format` skill. Nie opisuj decyzji swobodną prozą gdzie indziej.
- **Niepewność jest widoczna, nie ukrywana.** Fakty niezweryfikowane lub pochodzące z jednej, niepewnej relacji oznaczaj `<!-- TODO: do weryfikacji -->` w treści notatki, żeby człowiek mógł to później sprawdzić.

## Skille i agenci

Skille żyją w `.claude/skills/` — wywoływane jawnie (`/nazwa`) albo auto-ładowane przez Claude'a z kontekstu rozmowy. Osobne `.claude/commands/` to legacy, nieużywane w tym repo.

| Skill | Wywołanie | Rola |
|---|---|---|
| `setup` | `/setup` | Wizard startowy — tworzy vault, `CLAUDE.local.md`, pierwszy Inbox |
| `import` | `/import` | Przetwarza Inbox: konwersja, ekstrakcja faktów, linkowanie |
| `weekly-review` | `/weekly-review` | Cotygodniowy przegląd Inboxu i MOC-ów |
| `new-decision` | `/new-decision` | Zapis nowej decyzji w formacie decision logu |
| `find-gaps` | `/find-gaps` | Miesięczny audyt: luki, sprzeczności, nieaktualność |
| `interview` | `/interview` | Asysta w przepisywaniu wywiadów na notatki |
| `moc-maintenance` | bierny | Zasady utrzymania MOC-ów i indeksu, ładowane przez innych |
| `decision-log-format` | bierny | Dokładny format wpisu decyzji |
| `note-atomicity` | bierny | Zasada atomowości notatek |

**Subagenci nie dziedziczą skilli automatycznie.** Każdy agent w `.claude/agents/` musi mieć jawne pole `skills:` we frontmatterze. Agent bez tego pola nie wie, że dane skille istnieją, i uruchamia się "czysty".

| Agent | Rola | Skille |
|---|---|---|
| `onboarding-guide` | Prowadzi `/setup`, tłumaczy, dopytuje | `setup` |
| `librarian` | Dedup, linkowanie, aktualizacja MOC/indeksu | `moc-maintenance`, `note-atomicity`, `decision-log-format` |
| `interviewer` | Asysta w przepisaniu wywiadów na notatki | `interview`, `note-atomicity` |
| `auditor` | Cykliczny audyt: luki, sprzeczności, nieaktualność | `find-gaps`, `moc-maintenance` |

## Operacje (ingest / query / lint)

**Ingest.** Nowe źródło trafia do `99-Inbox/`. `/import` (albo `librarian`) czyta je, wyciąga fakty, proponuje domenę + linki + tagi, aktualizuje odpowiednie notatki encji/koncepcji i MOC-i, dopisuje wpis do `log.md`. Jedno źródło może dotknąć 10-15 plików w wiki — to normalne, nie znak, że coś poszło źle. Domyślnie: importuj źródła pojedynczo i pokazuj człowiekowi co się zmieniło, chyba że firma w `CLAUDE.local.md` ustawiła tryb wsadowy.

**Query.** Pytania odpowiadane są przez: najpierw `00-MOC/MOC-Glowna.md` + właściwy MOC tematyczny, potem drążenie w konkretne notatki. Dobre odpowiedzi (analiza, porównanie, synteza) nie znikają w historii czatu — jeśli mają trwałą wartość, proponuj zapisanie ich jako nowej notatki w wiki, z linkiem z odpowiedniego MOC.

**Lint.** `/find-gaps` uruchamiane cyklicznie (patrz rytm utrzymania w `CLAUDE.local.md`, domyślnie raz w miesiącu). Szuka: sprzeczności między notatkami, twierdzeń zdezaktualizowanych przez nowsze źródła, notatek-sierot bez linków przychodzących, ważnych pojęć wspominanych bez własnej notatki, brakujących cross-referencji.

## Poufność

Przed importem jakiegokolwiek źródła zawierającego dane klientów, finanse lub dane osobowe: sprawdź flagę w `CLAUDE.local.md` (`restricted_folders`). Jeśli źródło dotyczy folderu oznaczonego jako restricted, **nie przetwarzaj go automatycznie** — poinformuj użytkownika i poczekaj na jawną decyzję. `onboarding-guide` ustawia tę flagę podczas `/setup`.

## Aktualizacje frameworku

`.claude/` można aktualizować z repo-upstream (`git pull` lub `git subtree`) bez ryzyka nadpisania wiedzy firmy — `vault/` i `CLAUDE.local.md` nigdy nie są częścią tej synchronizacji. Nie edytuj `vault-template/` w działającej instancji firmowej; to źródło dla nowych vaultów, nie miejsce na bieżące notatki.

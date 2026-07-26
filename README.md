# Knowledge Tree Framework

Framework do budowy firmowej bazy wiedzy w Obsidianie, napędzany Claude Code. Sklonuj, uruchom `/setup`, i w jeden dzień masz działający, prowadzony-za-rączkę system budowania wiedzy firmy — bez potrzeby wcześniejszej znajomości Obsidiana czy Claude Code.

## Dla kogo to jest

Dla właściciela/zespołu średniej wielkości firmy, który chce przestać trzymać wiedzę firmową w głowach ludzi, w rozjechanych plikach Word/Excel i w wątkach mailowych — i zacząć budować z tego jedno, spójne, powiązane ze sobą źródło prawdy, które **samo się utrzymuje**.

## Jak to działa (w skrócie)

To nie jest kolejny system RAG, gdzie wrzucasz pliki i pytasz o nie chatbota. Zamiast tego Claude Code **czyta źródła i integruje je z istniejącą wiedzą** — aktualizuje notatki o klientach, procesach, decyzjach, dopisuje linki, oznacza sprzeczności. Wiedza jest budowana raz i utrzymywana, nie odkrywana od nowa przy każdym pytaniu.

- **Ty** dostarczasz surowy materiał (dokumenty, maile, wywiady) i zatwierdzasz to, co Claude proponuje.
- **Claude** robi całą papierkową robotę: streszcza, linkuje, taguje, aktualizuje mapy nawigacyjne (MOC-i), pilnuje spójności.
- **Git** wersjonuje każdą zmianę — historia repo to log tego, jak firma myślała w czasie.

## Wymagania

- [Git](https://git-scm.com/) zainstalowany na komputerze.
- [Claude Code](https://claude.com/claude-code) zainstalowany (`npm install -g @anthropic-ai/claude-code` albo wg instrukcji na stronie).
- [Obsidian](https://obsidian.md/) (darmowy) do przeglądania wiki — opcjonalny na start, ale to on daje graph view i wygodne czytanie notatek.
- Konto Anthropic z dostępem do Claude Code.

Nie musisz umieć programować. Jeśli nigdy nie widziałeś/aś terminala — poniższa instrukcja zakłada dokładnie to.

## Instalacja krok po kroku

1. **Otwórz terminal.** Na macOS: aplikacja "Terminal". Na Windows: "Terminal" albo Git Bash (zainstalowany razem z Gitem).
2. **Sklonuj repo** (podmień `<repo>` na adres tego repozytorium):
   ```bash
   git clone <repo> nazwa-twojej-firmy-wiedza
   cd nazwa-twojej-firmy-wiedza
   ```
3. **Uruchom Claude Code:**
   ```bash
   claude
   ```
4. **Wpisz komendę startową:**
   ```
   /setup
   ```
5. Odpowiadaj na pytania, które zada Claude — o branżę, priorytety, źródła wiedzy, poufność danych. Zajmie to kilka-kilkanaście minut.
6. Po zakończeniu `/setup` będziesz mieć:
   - folder `vault/` — Twoją firmową wiki,
   - `CLAUDE.local.md` — reguły dopasowane do Twojej firmy,
   - `vault/99-Inbox/START-HERE.md` — konkretną listę zadań na pierwszy tydzień.
7. **Otwórz `vault/` jako vault w Obsidianie** (Obsidian → "Open folder as vault" → wskaż folder `vault/` wewnątrz sklonowanego repo). Od teraz to Twoje okno na wiedzę firmy; Claude Code jest "programistą", który ją pisze i utrzymuje.

## Codzienna praca

| Częstotliwość | Co robisz | Komenda |
|---|---|---|
| Gdy masz coś nowego | Wrzuć plik/tekst do `vault/99-Inbox/` i powiedz Claude'owi | `/import` |
| Podjęliście decyzję | Zapisz ją od razu, zanim szczegóły umkną pamięci | `/new-decision` |
| Masz nagraną/spisaną rozmowę | Przepisz wiedzę "z głowy" na notatki | `/interview` |
| Co tydzień | Przegląd Inboxu, sprzątanie, aktualizacja map nawigacyjnych | `/weekly-review` |
| Co miesiąc | Audyt: co nieaktualne, sprzeczne, brakujące | `/find-gaps` |

Pełne zasady i filozofia frameworku: [CLAUDE.md](CLAUDE.md). Zasady specyficzne dla Twojej firmy (wygenerowane przy `/setup`): `CLAUDE.local.md`.

## Struktura repo

```
knowledge-tree-framework/
├── README.md              # ten plik
├── CLAUDE.md              # reguły silnika — uniwersalne, aktualizowalne z upstreamu
├── CLAUDE.local.md        # reguły Twojej firmy — generowane przez /setup, nie synchronizowane
├── .claude/
│   ├── skills/            # /setup, /import, /weekly-review, /new-decision, /find-gaps, /interview + skille bierne
│   └── agents/             # onboarding-guide, librarian, interviewer, auditor
├── vault-template/         # szkielet nowego vaulta (nie edytuj w działającej instancji)
├── vault/                  # TWOJA WIEDZA — generowana z vault-template, Twoja własność
└── scripts/init.sh         # alternatywa dla /setup: tworzy vault/ z szablonu jedną komendą
```

`.claude/` (silnik) i `vault/` (dane Twojej firmy) są celowo rozdzielone — aktualizacja frameworku (`git pull` z upstreamu) nigdy nie nadpisuje Twojej wiedzy.

## Bezpieczeństwo i poufność

`/setup` zapyta wprost, czy w danych, które będziesz importować, są informacje o klientach, finanse czy dane osobowe pracowników — i pozwoli oznaczyć foldery jako wyłączone z automatycznego przetwarzania. Możesz to później zmienić w `CLAUDE.local.md`. Domyślnie: gdy nie masz pewności, trzymaj wrażliwe dane poza automatycznym pipeline'em, dopóki świadomie nie zdecydujesz inaczej.

## Aktualizacja frameworku

Framework (`.claude/`) można aktualizować niezależnie od Twojej wiedzy (`vault/`):

```bash
git pull upstream main
```

Jeśli chcesz pełnego rozdzielenia historii frameworku od historii Twojej firmy, rozważ `git subtree` — Claude Code (`librarian`) może Ci pomóc to skonfigurować.

## Filozofia (skrót)

- **Append-first, refine later** — surowa wiedza najpierw do Inboxu, porządkowanie potem.
- **Human-in-the-loop** — Claude proponuje, Ty zatwierdzasz i edytujesz.
- **Wersjonowanie jak w kodzie** — każda zmiana to commit.
- **Małe, atomowe notatki + linki** — jedna notatka = jedna idea, siła jest w połączeniach.

Pełny opis filozofii i architektury: [CLAUDE.md](CLAUDE.md).

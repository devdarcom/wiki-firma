# Knowledge Tree Framework — Plan Projektu

> Framework do budowy firmowej bazy wiedzy w Obsidianie, napędzany Claude Code, do pobrania z GitHuba i wdrożenia w dowolnej firmie.

---

## 1. Cel i filozofia

**Cel:** stworzyć open-source'owy framework, który dowolna firma (średniej wielkości, PL) może sklonować z GitHuba i w ciągu jednego dnia mieć działający, prowadzony-za-rączkę system budowania bazy wiedzy — bez potrzeby znajomości Obsidiana czy Claude Code na start.

**Filozofia (podejście Karpathy'ego, zaadaptowane do KM):**

- **Append-first, refine later** — surowa wiedza najpierw trafia do bufora (`Inbox`), dopiero potem AI pomaga ją sprzątać, tagować i linkować. Nie czekamy na "idealną" strukturę.
- **Human-in-the-loop, nie autopilot** — Claude proponuje (podsumowania, linki, tagi, MOC-i), człowiek zatwierdza i edytuje. AI jest edytorem-parą, nie wyrocznią.
- **Wersjonowanie jak w kodzie** — każda zmiana to commit w Git. Historia = log tego, jak firma myślała w czasie, nie tylko stan końcowy.
- **Małe, atomowe notatki + linki** — jedna notatka = jedna idea/decyzja/proces. Siła jest w połączeniach (graph), nie w długości pojedynczego pliku.

**Dlaczego Obsidian + Claude Code:**

| Obsidian | Claude Code |
|---|---|
| Zwykłe pliki `.md` na dysku, brak vendor lock-in | Pełny dostęp do systemu plików vaulta |
| Graph view + linkowanie `[[notatka]]` | Masowy import, tagowanie, dedup, generowanie MOC-ów |
| Lokalny, działa offline | Automatyzacja cyklicznych porządków (skille/agenty) |

---

## 2. Architektura — dwie rozdzielone warstwy

```
knowledge-tree-framework/
├── README.md                      # instrukcja "za rączkę" krok po kroku
├── CLAUDE.md                      # reguły rdzenia (uniwersalne, wersjonowane)
├── .claude/
│   ├── skills/
│   │   ├── setup/SKILL.md             # wizard startowy -> /setup
│   │   ├── import/SKILL.md            # przetwarzanie Inboxu -> /import
│   │   ├── weekly-review/SKILL.md     # cotygodniowy przegląd -> /weekly-review
│   │   ├── new-decision/SKILL.md      # wpis do decision log -> /new-decision
│   │   ├── find-gaps/SKILL.md         # audyt luk/sprzeczności -> /find-gaps
│   │   ├── interview/SKILL.md         # asysta w wywiadach -> /interview
│   │   ├── moc-maintenance/SKILL.md   # wiedza bierna, auto-ładowana
│   │   ├── decision-log-format/SKILL.md
│   │   └── note-atomicity/SKILL.md    # zasada "jedna notatka = jedna idea"
│   └── agents/
│       ├── onboarding-guide.md    # skills: setup
│       ├── librarian.md           # skills: moc-maintenance, note-atomicity, decision-log-format
│       ├── interviewer.md         # skills: interview, note-atomicity
│       └── auditor.md             # skills: find-gaps, moc-maintenance
├── vault-template/                # szkielet kopiowany do nowej instancji
│   ├── 00-MOC/
│   ├── 99-Inbox/
│   └── _templates/
└── scripts/
    └── init.sh                    # tworzy vault/ z template + git init
```

**Zasada rozdziału:**
- `.claude/` = **silnik** frameworku — uniwersalny, aktualizowalny przez `git pull` z upstreamu.
- `vault/` (generowany z `vault-template/`) = **dane konkretnej firmy** — nigdy nie mieszane z silnikiem, więc aktualizacja frameworku nie nadpisuje niczyjej wiedzy.

**Ważne (stan na 2026):** custom slash commands zostały scalone ze skillami w Claude Code — wszystko żyje w `.claude/skills/`, wywoływane albo jawnie (`/nazwa`), albo auto-ładowane przez Claude'a z kontekstu. Osobne `.claude/commands/` to już tylko legacy.

**Subagenci nie dziedziczą skilli automatycznie** — każdy agent musi mieć jawnie zadeklarowane pole `skills:` we frontmatterze, inaczej startuje "czysty" i nie wie, że dane skille istnieją.

---

## 3. Struktura vaulta docelowego (per firma)

```
vault/
├── 00-MOC/                    # Maps of Content - huby nawigacyjne
│   ├── MOC-Glowna.md          # punkt wejścia
│   ├── MOC-Procesy.md
│   ├── MOC-Decyzje.md
│   ├── MOC-Produkty.md
│   ├── MOC-Klienci.md
│   └── MOC-Ludzie-Role.md
├── 01-Procesy/                 # SOP, workflow, onboarding
├── 02-Decyzje/                 # decision log: kontekst → decyzja → skutki
├── 03-Produkty/                # dokumentacja produktowa/techniczna
├── 04-Klienci/                 # wiedza o klientach, kontraktach, historii
├── 05-Ludzie/                  # role, kompetencje, mapa ekspertyz
├── 06-Rynek-Konkurencja/
├── 99-Inbox/                   # surowy zrzut, jeszcze nieprzetworzony
│   └── START-HERE.md           # generowany przez onboarding-guide
└── _templates/                 # szablony notatek (Templater)
```

**MOC vs folder:** folder = gdzie plik fizycznie leży; MOC = jak myślisz o tym, co plik znaczy. Jedna notatka może pojawiać się na kilku MOC-ach naraz (np. "Onboarding pracownika" na `MOC-Procesy` i `MOC-Ludzie-Role`).

---

## 4. Mapowanie: skille i agenty

| Agent | Rola | Zadeklarowane skille |
|---|---|---|
| `onboarding-guide` | Prowadzi setup, dopytuje, tłumaczy | `setup` |
| `librarian` | Dedup, linkowanie, aktualizacja MOC | `moc-maintenance`, `note-atomicity`, `decision-log-format` |
| `interviewer` | Asysta w przepisaniu wywiadów na notatki | `interview`, `note-atomicity` |
| `auditor` | Miesięczny audyt: luki, sprzeczności, nieaktualność | `find-gaps`, `moc-maintenance` |

Zasada: agent dostaje **tylko** skille potrzebne do swojej wąskiej roli — nie wszystkie naraz (izolacja kontekstu).

---

## 5. Pipeline importu wiedzy (3 typy źródeł)

1. **Dokumenty** (Word/PDF/Excel) → `99-Inbox/` → `librarian`/`import` konwertuje na markdown, wyciąga fakty, proponuje domenę + linki.
2. **Maile/czaty** (mbox, Slack/Teams export) → filtrowanie szumu, wyciąganie tylko decyzji/ustaleń, link do oryginalnego wątku jako referencja.
3. **Wiedza "w głowach ludzi"** → nagrane/transkrybowane krótkie wywiady → `interviewer` robi strukturalne notatki + zostawia komentarze `<!-- TODO: do weryfikacji -->` w miejscach niepewnych.

---

## 6. Doświadczenie użytkownika — dzień 1

```bash
git clone <repo> firma-wiedza && cd firma-wiedza
claude
> /setup
```

`onboarding-guide` (aktywowany przez `/setup`):
1. Tłumaczy w kilku zdaniach ideę całego podejścia.
2. Zadaje pytania: priorytet startowy, główne źródła wiedzy, poziom komfortu z CLI/Git.
3. Generuje **`CLAUDE.local.md`** — spersonalizowane reguły (nazwy domen dopasowane do branży, ton, kolejność importu).
4. Tworzy `vault/` z `vault-template/`, z gotowymi MOC-ami dla wybranych domen.
5. Zostawia `99-Inbox/START-HERE.md` z konkretną listą zadań na pierwszy tydzień.
6. `git init` + pierwszy commit.

---

## 7. Rytm utrzymania

| Częstotliwość | Co się dzieje | Kto/co |
|---|---|---|
| Codziennie | Surowy zrzut do Inbox (2 min) | Użytkownik |
| Co tydzień | `/weekly-review` — przetwarza Inbox, aktualizuje MOC-i, szuka duplikatów i osieroconych notatek | `librarian` |
| Co miesiąc | `/find-gaps` — raport: co nieaktualne / sprzeczne / brakujące | `auditor` |

---

## 8. Bezpieczeństwo i poufność

- Przed importem zdecydować świadomie: czy dane klientów/finanse/dane osobowe w ogóle trafiają do plików przetwarzanych przez API, czy zostają w osobnym, nieautomatyzowanym folderze.
- `onboarding-guide` powinien zapytać o to na etapie `/setup` i ustawić odpowiednią flagę w `CLAUDE.local.md`, blokującą automatyczne przetwarzanie wskazanych folderów.

---

## 9. Aktualizacje frameworku (dla użytkowników publicznego repo)

- **Prosta opcja:** `git pull` z repo-upstream na `.claude/`, `vault/` pozostaje nietknięty.
- **Zaawansowana opcja:** `git subtree`, żeby historia aktualizacji frameworku była oddzielona od historii wiedzy firmy.

---

## 10. Plan wdrożenia — kolejność prac

**Środowisko: Claude Code (terminal/desktop), nie chat.** Ten dokument to specyfikacja wejściowa dla sesji w Claude Code.

1. `mkdir knowledge-tree-framework && cd knowledge-tree-framework && git init`
2. Napisać `CLAUDE.md` — reguły rdzenia (nazewnictwo, atomowość notatek, wymóg linkowania do MOC, format decision log).
3. Napisać `.claude/skills/setup/SKILL.md` — najważniejszy skill, serce doświadczenia "za rączkę".
4. Napisać `.claude/agents/onboarding-guide.md` (z `skills: setup`).
5. Przetestować `/setup` na pustym repo — iterować na pytaniach i logice generowania `CLAUDE.local.md`.
6. Zbudować `vault-template/` (MOC-i szkieletowe, `_templates/`).
7. Dopisać pozostałe skille: `import`, `weekly-review`, `new-decision`, `find-gaps`, `interview`, `moc-maintenance`, `decision-log-format`, `note-atomicity`.
8. Dopisać pozostałych agentów: `librarian`, `interviewer`, `auditor` — każdy z właściwym polem `skills:`.
9. `scripts/init.sh` — automatyzacja tworzenia `vault/` z template + `git init`.
10. Napisać `README.md` — instrukcja instalacji dla kogoś, kto nigdy nie widział Claude Code.
11. Przetestować cały cykl na fikcyjnej "firmie testowej" — od `/setup` po `/weekly-review`.
12. Publikacja na GitHubie.

---

## 11. Otwarte pytania do dograna w trakcie budowy

- [ ] Dokładna treść pytań w `/setup` (rozgałęzienia wg poziomu technicznego)
- [ ] Format decision log — dokładne pola (kontekst / opcje / decyzja / kto / kiedy / skutki)
- [ ] Czy `interviewer` ma wspierać nagrania audio (transkrypcja) czy tylko gotowe transkrypty tekstowe
- [ ] Dokładna logika `disallowedTools: Skill(...)` dla ograniczenia dostępu agentów do wybranych skilli
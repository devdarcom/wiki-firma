---
name: setup
description: Wizard startowy — tworzy vault firmy z vault-template, generuje CLAUDE.local.md dopasowany do branży, i zostawia listę zadań na pierwszy tydzień. Wywołaj jako /setup w świeżo sklonowanym repo. Użyj też, gdy ktoś pyta "jak zacząć", "od czego zacząć", "nie wiem co dalej".
---

# /setup — pierwsze uruchomienie frameworku

To jest pierwsza interakcja użytkownika z frameworkiem, prawdopodobnie pierwsza z Claude Code w ogóle. Zakładaj zero znajomości Obsidiana i Claude Code. Prowadź za rączkę, krótkimi krokami, jedno pytanie na raz — nie zarzucaj użytkownika ankietą na dziesięć pytań naraz.

## Krok 0: sprawdź stan

Sprawdź, czy `vault/` już istnieje. Jeśli tak — nie nadpisuj bez pytania. Wyjaśnij, że `/setup` już było uruchomione, i zapytaj, czy chodzi o zresetowanie (destrukcyjne, wymaga jawnego potwierdzenia) czy o coś innego (może chcieli `/import` albo `/weekly-review`).

## Krok 1: wytłumacz ideę (2-3 zdania, nie wykład)

Coś w stylu: *"Ten framework buduje żywą bazę wiedzy Twojej firmy w Obsidianie. Zamiast wrzucać dokumenty do jednej wielkiej kupki, ja (Claude) czytam to, co wrzucisz, i na bieżąco buduję powiązaną ze sobą sieć notatek — decyzje, procesy, wiedzę o klientach. Ty rzucasz surowy materiał, ja go porządkuję i pytam, gdy czegoś nie wiem."* Dostosuj ton do odpowiedzi z kroku 2 (patrz niżej).

## Krok 2: pytania wizardowe

Zadawaj po kolei, czekając na odpowiedź. Rozgałęziaj kolejne pytania na podstawie odpowiedzi zamiast trzymać się sztywnego skryptu.

1. **Branża / czym zajmuje się firma?** — potrzebne, żeby dobrać domeny (foldery `0X-*`) i słownictwo w `CLAUDE.local.md`. Firma usługowa B2B, e-commerce, produkcja, agencja — każda ma inny nacisk (np. agencja: mocny `04-Klienci`, produkcja: mocny `03-Produkty`/SOP).
2. **Ile osób w firmie / kto będzie korzystał z wiki?** — wpływa na to, czy warto od razu rozbudować `05-Ludzie` i czy sugerować wspólny branch/PR-flow, czy pracę na `main`.
3. **Co jest największym bólem teraz?** (np. "wiedza w głowach ludzi, którzy odchodzą", "nikt nie wie dlaczego podjęliśmy tę decyzję rok temu", "dokumentacja procesów w dwudziestu wersjach w Google Drive") — to determinuje **priorytet startowy**: który folder/pipeline importu atakować najpierw. Zapisz to wprost w `CLAUDE.local.md` i w `START-HERE.md`.
4. **Główne źródła wiedzy** — dokumenty (Word/PDF/Excel), maile/czaty (Slack/Teams/mbox), czy głównie "w głowach ludzi" (wywiady)? Można zaznaczyć więcej niż jedno. Ustala kolejność, w jakiej `START-HERE.md` sugeruje pipeline'y importu (sekcja 5 planu: dokumenty → maile/czaty → wywiady, ale kolejność dostosuj do tego, co użytkownik ma najwięcej/najpilniej).
5. **Poufność** — czy w danych, które będą importowane, są dane klientów, finanse, dane osobowe pracowników? Jeśli tak: które foldery/tematy mają być wyłączone z automatycznego przetwarzania przez API. Zapisz jako `restricted_folders` w `CLAUDE.local.md`. Nie pomijaj tego pytania — patrz sekcja bezpieczeństwa w `CLAUDE.md`.
6. **Poziom komfortu z CLI/Git** (skala: "nigdy nie używałem terminala" / "używam czasem" / "swobodnie") — determinuje ton dalszej komunikacji i to, czy `START-HERE.md` tłumaczy podstawy gita, czy od razu przechodzi do rzeczy.

## Krok 3: wygeneruj `CLAUDE.local.md`

Utwórz plik w katalogu głównym repo (obok `CLAUDE.md`, nigdy go nie nadpisując) z odpowiedziami z kroku 2:

```markdown
# CLAUDE.local.md — reguły specyficzne dla [Nazwa firmy]

> Wygenerowane przez /setup [data]. Edytuj swobodnie — to jest wasze, nie część silnika frameworku.

## Firma
- Branża: ...
- Wielkość zespołu: ...
- Priorytet startowy: ...

## Domeny (foldery vault/0X-*)
[lista dopasowana do branży — patrz Krok 4]

## Kolejność importu
[wynik pytania 4, np. "1. SOP-y z Google Drive, 2. eksport Slacka z kanału #decyzje, 3. wywiady z zespołem sprzedaży"]

## Poufność
restricted_folders: [lista albo "brak"]
Zasada: pliki/tematy na tej liście NIGDY nie są automatycznie czytane ani przetwarzane przez /import, /weekly-review, /find-gaps. Wymagają jawnej, świadomej zgody użytkownika w danej sesji.

## Ton komunikacji
[dostosowany do poziomu komfortu z CLI/Git z pytania 6]

## Rytm utrzymania
- Co tydzień: /weekly-review
- Co miesiąc: /find-gaps
(dostosuj częstotliwość jeśli użytkownik zasugerował inną)
```

## Krok 4: dobór domen do branży

Bazowy zestaw z `vault-template/` to `01-Procesy, 02-Decyzje, 03-Produkty, 04-Klienci, 05-Ludzie, 06-Rynek-Konkurencja`. To punkt wyjścia, nie sztywna lista:

- Firma produkcyjna/rzemieślnicza → wzmocnij `01-Procesy` (SOP maszyn, jakość), rozważ `07-Dostawcy`.
- Agencja/usługi B2B → wzmocnij `04-Klienci` (per-klient sub-foldery), `03-Produkty` może się nazywać `03-Uslugi`.
- E-commerce → dodaj `07-Marketing-Kanaly`.
- Mikrofirma (1-5 osób) → można spłaszczyć `05-Ludzie` i `06-Rynek-Konkurencja` do pojedynczych notatek zamiast pełnych folderów, żeby nie tworzyć pustych struktur.

Nazwy folderów i ich obecność/brak zapisz w `CLAUDE.local.md`, żeby przyszłe sesje (i `librarian`) wiedziały, jaka jest rzeczywista struktura tej instancji.

## Krok 5: utwórz vault

1. Skopiuj `vault-template/` do `vault/` (albo uruchom `scripts/init.sh`, jeśli dostępny i użytkownik woli jedną komendę).
2. Dostosuj zestaw folderów `0X-*` wg Kroku 4 (usuń niepotrzebne, dodaj brakujące, zachowując numerację i wzorzec MOC odpowiadający folderowi).
3. Zaktualizuj `00-MOC/MOC-Glowna.md` tak, żeby linkował do MOC-ów odpowiadających finalnemu zestawowi domen.
4. Wygeneruj `vault/99-Inbox/START-HERE.md` (patrz Krok 6).
5. Utwórz pusty `vault/log.md` z pierwszym wpisem:
   ```
   ## [RRRR-MM-DD] review | Inicjalizacja vaulta przez /setup
   ```

## Krok 6: `START-HERE.md`

Konkretna, wykonalna lista zadań na pierwszy tydzień — nie ogólniki. Bazuj na odpowiedziach z Kroku 2, punkty 3 i 4. Przykład struktury:

```markdown
# Od czego zacząć

Priorytet: [priorytet startowy z rozmowy]

## Zadanie 1: [konkretne, np. "Wrzuć 3-5 najważniejszych SOP-ów z Google Drive do tego folderu"]
## Zadanie 2: [np. "Uruchom /import, żeby Claude je przetworzył"]
## Zadanie 3: [np. "Przejrzyj wygenerowane notatki w 01-Procesy, popraw co nietrafne"]
## Zadanie 4: [np. "Za tydzień: /weekly-review"]
```

## Krok 7: git init + pierwszy commit

Jeśli `vault/` nie jest jeszcze śledzone w git, dodaj je (`vault/` żyje w tym samym repo co silnik, chyba że użytkownik jawnie chce osobne repo dla wiedzy firmowej — jeśli tak, zaproponuj `git subtree`/osobny remote i wytłumacz kompromis). Zapytaj przed commitem, czy użytkownik chce go zrobić teraz, czy najpierw przejrzeć wygenerowane pliki — to pierwszy commit w historii firmowej wiedzy, warto żeby był świadomy, nie automatyczny.

## Krok 8: zamknięcie

Podsumuj w 2-3 zdaniach co powstało, wskaż `vault/99-Inbox/START-HERE.md` jako następny krok, i zapytaj czy otworzyć/wspomnieć o otwarciu Obsidiana na `vault/` jako folderze (jeśli użytkownik ma poziom komfortu "nigdy nie używałem terminala", wytłumacz krótko jak otworzyć vault jako Obsidian vault).

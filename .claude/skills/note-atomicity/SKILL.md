---
name: note-atomicity
description: Zasada "jedna notatka = jedna idea". Ładowana biernie przez agentów tworzących lub dzielących notatki (librarian, interviewer). Nie wywoływana jako slash command.
---

# Atomowość notatek

Jedna notatka w `vault/` reprezentuje **jedną** ideę, decyzję, proces, encję (osoba/klient/produkt) albo koncept. Nie mieszaj poziomów.

## Test praktyczny

Zadaj pytanie: *"Czy tytuł tej notatki jednym zdaniem opisuje jej całą treść?"* Jeśli musisz użyć spójnika "i" albo "oraz" żeby opisać, o czym jest notatka ("Onboarding i offboarding pracowników"), to prawdopodobnie są to dwie notatki.

## Kiedy dzielić

- Notatka rośnie i zaczyna zawierać sekcje, które mogłyby same być linkowane skądinąd niezależnie od reszty.
- Dwa fragmenty notatki są aktualizowane w zupełnie innym rytmie (np. stały proces vs. bieżący status projektu).
- Ktoś linkuje tylko do jednej sekcji notatki, nigdy do całości — sygnał, że ta sekcja to osobna idea.

**Jak dzielić:** wydziel nową notatkę, przenieś treść, zostaw w oryginale link `[[nowa-notatka]]` w miejscu, gdzie była treść. Zaktualizuj MOC-i, które linkowały do oryginału — sprawdź, czy powinny też linkować do nowej notatki.

## Kiedy NIE dzielić

- Notatka jest krótka (kilka-kilkanaście linii) i podpunkty są ściśle częścią jednej idei (np. kroki jednego procesu, pola jednej decyzji).
- Dzielenie tylko po to, żeby "było więcej plików" — atomowość służy klarowności grafu, nie jest celem samym w sobie.

## Rozmiar nie jest kryterium

Notatka może być długa i wciąż atomowa (szczegółowy SOP), albo krótka i nieatomowa (dwuzdaniowa notatka łącząca dwie niepowiązane decyzje). Kryterium to spójność tematu, nie liczba linii.

## Linkowanie zamiast duplikowania

Jeśli fakt/decyzja/proces jest relevantny w dwóch miejscach, nie kopiuj treści — stwórz notatkę raz i linkuj `[[nazwa-notatki]]` z obu miejsc. Duplikacja treści to najczęstsze źródło sprzeczności wykrywanych później przez `find-gaps`.

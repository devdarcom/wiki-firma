#!/usr/bin/env bash
# Tworzy vault/ z vault-template/ i robi pierwszy commit.
# Nie nadpisuje istniejącego vault/ bez potwierdzenia.
#
# Uzycie: scripts/init.sh
#
# To jest skrot dla /setup uruchamianego w Claude Code. /setup w Claude Code
# dodatkowo generuje CLAUDE.local.md dopasowany do branzy i START-HERE.md
# z konkretnymi zadaniami - ten skrypt tylko tworzy szkielet plikow.

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TEMPLATE_DIR="$ROOT_DIR/vault-template"
VAULT_DIR="$ROOT_DIR/vault"

if [ ! -d "$TEMPLATE_DIR" ]; then
  echo "Błąd: nie znaleziono $TEMPLATE_DIR. Uruchamiasz ten skrypt z właściwego repo?" >&2
  exit 1
fi

if [ -d "$VAULT_DIR" ]; then
  echo "Folder vault/ już istnieje pod $VAULT_DIR."
  read -r -p "Nadpisać istniejący vault/? To nieodwracalne bez cofnięcia w gicie. [t/N] " confirm
  if [[ ! "$confirm" =~ ^[tT]$ ]]; then
    echo "Przerwano. Vault pozostał nietknięty."
    exit 0
  fi
  rm -rf "$VAULT_DIR"
fi

cp -R "$TEMPLATE_DIR" "$VAULT_DIR"
echo "Utworzono $VAULT_DIR z vault-template/."

if [ ! -d "$ROOT_DIR/.git" ]; then
  git -C "$ROOT_DIR" init -q
  echo "Zainicjalizowano repozytorium git."
fi

git -C "$ROOT_DIR" add vault/
if git -C "$ROOT_DIR" diff --cached --quiet; then
  echo "Brak zmian do commitowania."
else
  git -C "$ROOT_DIR" commit -q -m "Inicjalizacja vaulta z vault-template"
  echo "Utworzono pierwszy commit z zawartością vault/."
fi

cat <<'EOF'

Gotowe. Kolejne kroki:
  1. Uruchom `claude` w tym repo.
  2. Wpisz `/setup`, żeby dopasować vault do Twojej firmy (branża, domeny,
     poufność) i wygenerować CLAUDE.local.md oraz START-HERE.md.
  3. Otwórz folder vault/ jako vault w Obsidianie.
EOF

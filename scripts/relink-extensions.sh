#!/bin/sh
# Haelt die Hardlinks im MoneyMoney-Extensions-Ordner auf den Dateien der
# Eigenrepos aktuell. Git-Operationen (Pull/Merge/Checkout) und Editoren
# mit atomarem Speichern ersetzen die Datei-Inode: Der Eintrag im
# Extensions-Ordner zeigt dann auf die alte Kopie statt auf die neue
# Entwicklerdatei. Dieses Skript verlinkt nur neu, wenn die Inodes
# abweichen, und ist sonst ein No-Op.
#
# Start: manuell nach Editor-Saves, die die Inode ersetzen, sowie
# automatisch per Git-Hooks (post-checkout/post-merge) in den
# Eigenrepos: Hooks (lokal in .git/hooks) rufen dieses Skript auf.
# Ein LaunchAgent geht nicht: Hintergrundprozesse duerfen den
# MoneyMoney-Container per TCC/Sandbox nicht veraendern.

set -u

EXT_DIR="$HOME/Library/Containers/com.moneymoney-app.retail/Data/Library/Application Support/MoneyMoney/Extensions"
DEV_ROOT="$(cd "$(dirname "$0")/.." && pwd)"

link_one() {
  src="$DEV_ROOT/$1/$2"
  dst="$EXT_DIR/$2"
  [ -f "$src" ] || return 0
  if [ -e "$dst" ] && [ "$(stat -f %i "$src")" = "$(stat -f %i "$dst")" ]; then
    return 0
  fi
  rm -f "$dst" && ln "$src" "$dst"
}

link_one "Amazon-MoneyMoney" "amazon-bestellungen.lua"
link_one "Bank-of-America-MoneyMoney" "Bank of America.lua"
link_one "Fidelity-MoneyMoney" "Fidelity.lua"
link_one "Givve-MoneyMoney" "Givve Prepaid.lua"
link_one "MLP-Versicherungen-MoneyMoney" "MLP Versicherungen.lua"
link_one "Pluxee-MoneyMoney" "Pluxee Benefits.lua"
link_one "Presidential-Bank-MoneyMoney" "Presidential Bank.lua"
link_one "Shareview-MoneyMoney" "Shareview.lua"

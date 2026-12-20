#!/bin/bash
# Copyright (c) 2026 cherifVN - Licensed under the MIT License

set -e

SERVER_IP="${1:-152.53.209.191}"
LAUNCHER_URL="http://erupe.custom/launcher"

echo "=== 1. Network configuration (/etc/hosts) ==="
for domain in "erupe.custom" "zerulight.cc"; do
    if grep -qE "[[:space:]]+$domain([[:space:]]|$)" /etc/hosts; then
        sudo sed -i -E "s#^.*[[:space:]]+$domain([[:space:]]|$)#$SERVER_IP $domain#" /etc/hosts
    else
        echo "$SERVER_IP $domain" | sudo tee -a /etc/hosts > /dev/null
    fi
done
sudo resolvectl flush-caches 2>/dev/null || true

echo "=== 2. Checking Japanese locale ==="
if ! locale -a 2>/dev/null | grep -qi "ja_JP.utf8"; then
    if command -v dnf &>/dev/null; then sudo dnf install -y glibc-langpack-ja
    elif command -v apt &>/dev/null; then sudo apt update && sudo apt install -y locales && sudo sed -i 's/# ja_JP.UTF-8/ja_JP.UTF-8/' /etc/locale.gen && sudo locale-gen
    elif command -v pacman &>/dev/null; then sudo sed -i 's/#ja_JP.UTF-8/ja_JP.UTF-8/' /etc/locale.gen && sudo locale-gen
    fi
fi

echo "=== 3. Select Wine / Proton prefix folder ==="
if command -v kdialog &>/dev/null; then
    PREFIX=$(kdialog --title "Select your Proton/Wine prefix (containing drive_c)" --getexistingdirectory "$HOME" 2>/dev/null || true)
elif command -v zenity &>/dev/null; then
    PREFIX=$(zenity --file-selection --directory --title="Select your Proton/Wine prefix (containing drive_c)" --filename="$HOME/" 2>/dev/null || true)
else
    read -rp "Paste the full path to your prefix folder (containing drive_c): " PREFIX
fi

PREFIX="${PREFIX%\"}"
PREFIX="${PREFIX#\"}"
PREFIX="${PREFIX%\'}"
PREFIX="${PREFIX#\'}"

[ -d "$PREFIX/pfx" ] && PREFIX="$PREFIX/pfx"

if [ -z "$PREFIX" ] || [ ! -d "$PREFIX" ]; then
    echo "Cancelled or invalid folder."
    exit 1
fi

WINE_BIN=$(find "$HOME/.config/heroic/tools/proton" "$HOME/.local/share/Steam/compatibilitytools.d" -path "*/files/bin/wine" 2>/dev/null | sort -V | tail -n 1)
[ -z "$WINE_BIN" ] && WINE_BIN=$(command -v wine || true)

if [ -z "$WINE_BIN" ]; then
    echo "Error: No Wine or Proton binary found."
    exit 1
fi

echo "=== 4. Patching registry ($PREFIX) ==="
WINEPREFIX="$PREFIX" "$WINE_BIN" reg add "HKCU\Software\Microsoft\Internet Explorer\Main" /v "Start Page" /t REG_SZ /d "$LAUNCHER_URL" /f > /dev/null

echo "=== Done! Add LANG=ja_JP.UTF-8 to your game launch options. ==="

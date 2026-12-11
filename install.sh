#!/bin/sh
# Mangrove: fetches the newest mangrove-install.run (pre-releases too) and runs it.
#   curl -fsSL https://mangrove-root.github.io/install.sh | sh
#   curl -fsSL https://mangrove-root.github.io/install.sh | sh -s -- --greeter sddm
set -eu
api="https://api.github.com/repos/mangrove-root/mangrove-installer/releases?per_page=1"
url=$(curl -fsSL "$api" | grep -o '"browser_download_url": *"[^"]*/mangrove-install\.run"' | head -n1 | sed 's/.*"\(https:[^"]*\)"$/\1/')
[ -n "$url" ] || { echo "no Mangrove release found" >&2; exit 1; }
command -v bash >/dev/null || { echo "Mangrove's installer needs bash" >&2; exit 1; }
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
echo "Downloading $url"
curl -fL --progress-bar -o "$tmp/mangrove-install.run" "$url"
# the installer asks questions: its input is the terminal, not this pipe
bash "$tmp/mangrove-install.run" "$@" </dev/tty

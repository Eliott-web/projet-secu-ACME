#!/usr/bin/env bash
set -euo pipefail

lab_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "$lab_dir/traces"
touch "$lab_dir/traces/serveur.log"

printf 'ACME : http://127.0.0.1:8088/\nJournal : %s\n' "$lab_dir/traces/serveur.log"
python3 -u -m http.server 8088 --bind 127.0.0.1 --directory "$lab_dir/site" 2>&1 \
  | tee -a "$lab_dir/traces/serveur.log"

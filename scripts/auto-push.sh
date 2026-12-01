#!/bin/bash
# Laeuft auf dem Mac (per cron) und schiebt die Aenderungen der KI-Laeufe zu GitHub.
cd "/Users/jonathankunnemann/ClaudeOs/Aktienbeispiel" || exit 1
# Verwaiste git-Sperrdateien entfernen (die Cowork-Laeufe nicht loeschen duerfen)
find .git -maxdepth 1 \( -name '*.lock' -o -name 'stale-*' \) -mmin +10 -delete
git add -A
git diff --cached --quiet || git commit -q -m "KI-Bewertung $(date +%F)"
git pull --rebase --autostash -q && git push -q

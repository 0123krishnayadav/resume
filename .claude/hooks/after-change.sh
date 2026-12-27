#!/bin/bash
# Claude Code Stop hook: when resume.html or resume.css changed, runs check.sh, then asks once for the
# review steps in AGENTS.md. Exit 2 sends the message to Claude and keeps it working; exit 0 lets it stop.
set -uo pipefail
cd "$(dirname "$0")/../.." || exit 0
input=$(cat)
mkdir -p .build
seen=.build/reviewed   # fingerprint of the last version handled
failed=.build/failed   # exists while check.sh failures are being fixed

now=$(cat resume.html resume.css | shasum | cut -d' ' -f1)
if [ ! -f "$seen" ] && git diff --quiet HEAD -- resume.html resume.css 2>/dev/null; then echo "$now" > "$seen"; fi
[ "$now" = "$(cat "$seen" 2>/dev/null)" ] && { rm -f "$failed"; exit 0; }

# True when Claude is already continuing because of this hook.
again=false
grep -qE '"stop_hook_active": *true' <<< "$input" && again=true

if ! report=$(./check.sh 2>&1); then
  if $again && [ -f "$failed" ]; then
    rm -f "$failed"
    echo '{"systemMessage": "Resume check still fails. Run ./check.sh before sending it."}'
    exit 0
  fi
  touch "$failed"
  printf 'The resume changed and ./check.sh fails:\n%s\nFix this without inventing facts, or tell the user why you cannot.\n' "$report" >&2
  exit 2
fi

echo "$now" > "$seen"
# Edits made during the review itself need only check.sh, not another round of scoring.
if $again && [ ! -f "$failed" ]; then exit 0; fi
rm -f "$failed"
cat >&2 <<'MSG'
The resume changed and ./check.sh passes. Now do the "After every change" steps in AGENTS.md that you have not
done for this version: read the PDF, get a 1-10 score from a separate agent, run the ATS check on two websites
with the placeholder copy, and report the scores beside the last ones. If you are waiting for the user's answer
or they asked to skip this, do not start; tell them which steps are still to do.
MSG
exit 2

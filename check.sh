#!/bin/bash
# Checks the resume before sending or committing it. Changes nothing in the repo. Usage: ./check.sh
set -uo pipefail
cd "$(dirname "$0")" || exit 1
failed=0
ok() { echo "ok    $1"; }
bad() { echo "FAIL  $1"; failed=1; }

# 1. No sample values or unfinished text.
if grep -nEi '<mark|\[[^]]*\]|mock draft|do not send|TODO|TBD|XX+' resume.html; then
  bad "resume.html has sample or unfinished text (lines above)"
else ok "no sample or unfinished text"; fi

# 2. Fits on one page (the PDF builder refuses if not).
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
if message=$(./build.sh "$tmp/check.pdf" 2>&1); then ok "builds and fits on one page"; else bad "build: $message"; fi

# 3. Exactly one PDF, newer than its sources.
shopt -s nullglob
pdfs=(Krishna_Yadav_Resume_*.pdf)
if [ ${#pdfs[@]} -ne 1 ]; then
  bad "expected 1 resume PDF, found ${#pdfs[@]}: keep only the latest"
elif [ resume.html -nt "${pdfs[0]}" ] || [ resume.css -nt "${pdfs[0]}" ]; then
  bad "${pdfs[0]} is older than its sources: run ./build.sh"
else ok "${pdfs[0]} is up to date"; fi

# 4. Bullets keep their reading order for hiring systems.
if sed 's:/\*.*\*/::g' resume.css | grep -nE '^[^*]*position: *(absolute|relative) *[;}]'; then
  bad "resume.css uses position: absolute/relative"
else ok "text order is safe"; fi

[ $failed -eq 0 ] && echo "All checks passed. Now read the PDF yourself." || echo "Fix the FAIL lines first."
exit $failed

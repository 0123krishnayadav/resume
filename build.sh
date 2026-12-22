#!/bin/bash
# Builds Krishna_Yadav_Resume_YYYY-MM-DD.pdf from resume.html. Usage: ./build.sh [output.pdf]
# Needs only macOS and Apple's command line tools.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p .build
[ .build/topdf -nt topdf.swift ] || swiftc -O topdf.swift -o .build/topdf
.build/topdf resume.html "${1:-Krishna_Yadav_Resume_$(date +%F).pdf}"

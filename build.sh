#!/bin/bash
# Builds the PDF from resume.html. Usage: ./build.sh [output.pdf]
# Needs only macOS and Apple's command line tools.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p .build
[ .build/topdf -nt topdf.swift ] || swiftc -O topdf.swift -o .build/topdf
.build/topdf resume.html "${1:-Krishna_Yadav_Resume.pdf}"

#!/usr/bin/env bash
set -euo pipefail

MAIN="${1:-PaperReplyTemplate}"

if [[ ! -f "${MAIN}.tex" ]]; then
  echo "Error: ${MAIN}.tex not found." >&2
  echo "Usage: ./scripts/build-pdflatex.sh [main-file-without-extension]" >&2
  exit 1
fi

pdflatex -synctex=1 -interaction=nonstopmode -halt-on-error "${MAIN}.tex"
biber "${MAIN}"
pdflatex -synctex=1 -interaction=nonstopmode -halt-on-error "${MAIN}.tex"
pdflatex -synctex=1 -interaction=nonstopmode -halt-on-error "${MAIN}.tex"

echo "Built ${MAIN}.pdf with pdfLaTeX"

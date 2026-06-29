#!/usr/bin/env bash
set -euo pipefail

MAIN="${1:-PaperReplyTemplate}"

if [[ ! -f "${MAIN}.tex" ]]; then
  echo "Error: ${MAIN}.tex not found." >&2
  echo "Usage: ./scripts/build-xelatex.sh [main-file-without-extension]" >&2
  exit 1
fi

xelatex -synctex=1 -interaction=nonstopmode -halt-on-error "${MAIN}.tex"
biber "${MAIN}"
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error "${MAIN}.tex"
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error "${MAIN}.tex"

echo "Built ${MAIN}.pdf with XeLaTeX"

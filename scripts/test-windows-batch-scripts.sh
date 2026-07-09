#!/usr/bin/env bash
set -euo pipefail

assert_file_contains() {
  local file="$1"
  local pattern="$2"

  if [[ ! -f "$file" ]]; then
    echo "Missing expected file: $file" >&2
    exit 1
  fi

  if ! grep -Fq "$pattern" "$file"; then
    echo "Expected '$file' to contain: $pattern" >&2
    exit 1
  fi
}

assert_file_contains "scripts/build-xelatex.bat" "set \"MAIN=PaperReplyTemplate\""
assert_file_contains "scripts/build-xelatex.bat" "if not exist \"%MAIN%.tex\""
assert_file_contains "scripts/build-xelatex.bat" "xelatex -synctex=1 -interaction=nonstopmode -halt-on-error \"%MAIN%.tex\""
assert_file_contains "scripts/build-xelatex.bat" "biber \"%MAIN%\""
assert_file_contains "scripts/build-xelatex.bat" "Built %MAIN%.pdf with XeLaTeX"

assert_file_contains "scripts/build-pdflatex.bat" "set \"MAIN=PaperReplyTemplate\""
assert_file_contains "scripts/build-pdflatex.bat" "if not exist \"%MAIN%.tex\""
assert_file_contains "scripts/build-pdflatex.bat" "pdflatex -synctex=1 -interaction=nonstopmode -halt-on-error \"%MAIN%.tex\""
assert_file_contains "scripts/build-pdflatex.bat" "biber \"%MAIN%\""
assert_file_contains "scripts/build-pdflatex.bat" "Built %MAIN%.pdf with pdfLaTeX"

echo "Windows batch script checks passed."

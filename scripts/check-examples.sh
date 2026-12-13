#!/bin/sh
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cp "$root"/examples/*.ml "$tmp/"
cd "$tmp"
compiler=${OCAMLOPT:-ocamlopt}
"$compiler" -o eis.exe eis.ml
./eis.exe --test
./eis.exe 20e6 > clipped.csv 2> clipped.log
./eis.exe 800e6 > wide.csv 2> wide.log
grep -q 'no bracketed apex' clipped.log
grep -q 'interior sampled maximum' wide.log
test "$(wc -l < wide.csv)" -eq 82
if [ "${CHECK_OXCAML:-0}" = 1 ]; then
  "$compiler" -o locality.exe locality.ml
  ./locality.exe
  "$compiler" -o unboxed.exe unboxed.ml
  ./unboxed.exe
  if "$compiler" -c escape_rejected.ml > rejected.log 2>&1; then
    echo "Expected escape_rejected.ml to fail" >&2; exit 1
  fi
  if grep -Fq 'This value escapes its region' rejected.log; then
    :
  elif grep -Fq 'because it is "stack_"-allocated' rejected.log &&
       grep -Fq 'because it is a function return value' rejected.log; then
    :
  else
    cat rejected.log >&2; exit 1
  fi
fi

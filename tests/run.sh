#!/bin/bash
# Runs every test with the three engines. Start it in the folder of the package.
set -u
bad=0
out=$(mktemp -d)
export TEXINPUTS=".:"
export max_print_line=1000
if command -v python3 > /dev/null; then python3 tests/make_names.py || bad=1; fi
for engine in pdflatex xelatex lualatex; do
    $engine -interaction=nonstopmode -output-directory="$out" tests/cases.tex > "$out/cases.txt" 2>&1
    if grep -aq "can't find the format file" "$out/cases.txt"; then
        echo "$engine: not in this TeX Live"
        continue
    fi
    done=$(grep -aho 'CHECKS DONE: [0-9]*' "$out/cases.txt" | head -1)
    wrong=$(grep -a -c '^! ' "$out/cases.txt")
    echo "$engine: ${done:-did not finish}, wrong: $wrong"
    if [ -z "$done" ] || [ "$wrong" != 0 ]; then
        bad=1
        grep -a -A3 '^! ' "$out/cases.txt" | awk '!seen[$0]++' | head -24
        [ -n "$done" ] || tail -12 "$out/cases.txt"
    fi
    $engine -interaction=nonstopmode -output-directory="$out" tests/wrong.tex > "$out/wrong.txt" 2>&1
    for word in 'has a space in' 'longer than 63' 'has an Arabic tatweel'; do
        tr '\n' ' ' < "$out/wrong.txt" | sed 's/(idnlink) *//g; s/  */ /g' | grep -q "$word" || { bad=1; echo "$engine: no complaint: $word"; grep -a -A3 '^! ' "$out/wrong.txt" | head -8; }
    done
    for run in 1 2; do
        $engine -interaction=nonstopmode -output-directory="$out" tests/links.tex > "$out/links.txt" 2>&1
    done
    grep -a -A4 '^! ' "$out/links.txt" && bad=1
    mkdir -p result && cp "$out/links.pdf" "result/links-$engine.pdf"
done
exit $bad

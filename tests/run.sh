#!/usr/bin/env bash
# Compares your tools with the real ones on a set of input files.
#   tests/run.sh            test every tool that has been built
#   tests/run.sh mwc mhex   test only these
# Run it from the project folder, after building (for example: gcc ... mwc.c -o mwc).
cd "$(dirname "${BASH_SOURCE[0]}")/.." || exit 1

data="$(mktemp -d)"
trap 'rm -rf "$data"' EXIT
: > "$data/empty"
printf 'one line, no newline at the end' > "$data/no-newline"
printf 'alpha beta\n\n  gamma\tdelta  \nlast\n' > "$data/small"
for i in $(seq 1 25); do echo "line $i of twenty-five"; done > "$data/lines25"
head -c 3000 /dev/zero | tr '\0' 'x' > "$data/long-line"; echo >> "$data/long-line"
for i in $(seq 0 255); do printf "\\$(printf '%03o' "$i")"; done > "$data/all-bytes"
printf 'exactly sixteen!' > "$data/sixteen"

text_files="empty no-newline small lines25 long-line"
all_files="$text_files all-bytes sixteen"

pass=0; fail=0
check() {   # check TOOL FILE "reference command"
    local tool=$1 file=$2 ref=$3
    if ./"$tool" < "$data/$file" > "$data/out.mine" 2> "$data/err.mine" &&
       bash -c "$ref" < "$data/$file" > "$data/out.ref" &&
       cmp -s "$data/out.mine" "$data/out.ref"; then
        pass=$((pass + 1))
    else
        fail=$((fail + 1))
        echo "FAIL: $tool on '$file'  (compare with: $ref)"
        diff <(head -c 600 "$data/out.mine" | cat -A) <(head -c 600 "$data/out.ref" | cat -A) | head -n 6 | sed 's/^/    /'
        [ -s "$data/err.mine" ] && head -n 3 "$data/err.mine" | sed 's/^/    stderr: /'
    fi
}

tools="${*:-mcat mwc mnl mhead mhex}"
for tool in $tools; do
    if [ ! -x "./$tool" ]; then
        echo "skip: $tool (not built)"
        continue
    fi
    case "$tool" in
    mcat)  for f in $all_files;  do check mcat  "$f" "cat"; done ;;
    mwc)   for f in $text_files; do check mwc   "$f" "wc | awk '{print \$1, \$2, \$3}'"; done ;;
    mnl)   for f in $text_files; do check mnl   "$f" "cat -n"; done ;;
    mhead) for f in $text_files; do check mhead "$f" "head -n 10"; done ;;
    mhex)  for f in $all_files;  do check mhex  "$f" "hexdump -Cv"; done ;;
    *)     echo "unknown tool: $tool" ;;
    esac
done

echo "$pass passed, $fail failed"
[ "$fail" -eq 0 ]

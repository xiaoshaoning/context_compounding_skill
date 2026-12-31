#!/usr/bin/env bash
# Check the format of the entries in the personal store.
# Also check that each pointer in docs/CONTEXT.md refers to an existing file.
set -u
DIR="${CTX_DIR:-$HOME/.agent-context}"
fail=0

if [ ! -d "$DIR" ]; then echo "SKIP: $DIR does not exist"; exit 0; fi
shopt -s nullglob
files=("$DIR"/*.md)
if [ ${#files[@]} -eq 0 ]; then echo "SKIP: no entries in $DIR"; exit 0; fi

for f in "${files[@]}"; do
  for pat in '^# ' '^Repo: ' 'Decision/lesson' 'Reason' 'Obsolete when' 'Source'; do
    grep -q "$pat" "$f" || { echo "FAIL: $(basename "$f") has no $pat"; fail=1; }
  done
done

if [ -f docs/CONTEXT.md ]; then
  while IFS= read -r line; do
    case "$line" in
      *"~/.agent-context/"*)
        p="${line##*— }"; p="${p//\~/$HOME}"
        [ -f "$p" ] || { echo "FAIL: docs/CONTEXT.md has a broken pointer: $line"; fail=1; }
        ;;
    esac
  done < docs/CONTEXT.md
fi

[ $fail -eq 0 ] && echo "PASS: ${#files[@]} entries have the correct format"
exit $fail

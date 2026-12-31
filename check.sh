#!/usr/bin/env bash
# 校验个人库条目格式，以及当前仓库 docs/CONTEXT.md 的指针是否有效。
set -u
DIR="${CTX_DIR:-$HOME/.pi/agent/context}"
fail=0

if [ ! -d "$DIR" ]; then echo "SKIP: $DIR 不存在"; exit 0; fi
shopt -s nullglob
files=("$DIR"/*.md)
if [ ${#files[@]} -eq 0 ]; then echo "SKIP: $DIR 里没有条目"; exit 0; fi

for f in "${files[@]}"; do
  for pat in '^# ' '^Repo: ' '决策/教训' '为什么' '何时作废' '出处'; do
    grep -q "$pat" "$f" || { echo "FAIL: $(basename "$f") 缺 $pat"; fail=1; }
  done
done

if [ -f docs/CONTEXT.md ]; then
  while IFS= read -r line; do
    case "$line" in
      *"~/.pi/agent/context/"*)
        p="${line##*— }"; p="${p//\~/$HOME}"
        [ -f "$p" ] || { echo "FAIL: docs/CONTEXT.md 指针失效: $line"; fail=1; }
        ;;
    esac
  done < docs/CONTEXT.md
fi

[ $fail -eq 0 ] && echo "PASS: ${#files[@]} 条记录格式正确"
exit $fail

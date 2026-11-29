#!/usr/bin/env bash
# Lint every skill: frontmatter, name, description length, size budget, referenced files exist.
set -uo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"
fail=0
max_lines=120   # lean budget: detail belongs in references/
max_desc=1024

for f in skills/*/SKILL.md; do
  dir=$(basename "$(dirname "$f")")
  name=$(sed -n '2,10p' "$f" | grep -m1 '^name:' | sed 's/^name:[[:space:]]*//; s/"//g')
  desc=$(sed -n '2,10p' "$f" | grep -m1 '^description:' | sed 's/^description:[[:space:]]*//; s/^"//; s/"$//')
  [[ "$(head -1 "$f")" == "---" ]] || { echo "FAIL $f: no frontmatter"; fail=1; }
  [[ "$name" == "$dir" ]] || { echo "FAIL $f: name '$name' does not match folder '$dir'"; fail=1; }
  [[ -n "$desc" ]] || { echo "FAIL $f: no description"; fail=1; }
  (( ${#desc} <= max_desc )) || { echo "FAIL $f: description ${#desc} chars > $max_desc"; fail=1; }
  lines=$(wc -l < "$f")
  (( lines < max_lines )) || { echo "FAIL $f: $lines lines >= $max_lines"; fail=1; }
  for ref in $(grep -oE '`references/[A-Za-z0-9._-]+`' "$f" | tr -d '`' | sort -u); do
    [[ -f "skills/$dir/$ref" ]] || { echo "FAIL $f: missing $ref"; fail=1; }
  done
done

total=$(for f in skills/*/SKILL.md; do sed -n '2,10p' "$f" | grep -m1 '^description:'; done | wc -c)
echo "skills: $(ls -d skills/*/ | wc -l), description chars in total: $total"

bash "$root/scripts/check-sanitized.sh" || fail=1
[[ $fail -eq 0 ]] && echo "OK: skills lint passed"
exit $fail

#!/usr/bin/env bash
# Moves the pstack pin in .claude-plugin/marketplace.json to the newest upstream
# commit that changed the Claude Code tree, and adds a CHANGELOG line.
# Upstream (cursor/plugins) has no tags or releases for pstack: every pstack
# commit bumps "version" in its plugin.json, so the pin is a commit sha and the
# version is read from that commit.
# Usage: scripts/update-pstack-pin.sh [--check]
#   --check  only report; exit 0 if up to date, 10 if newer exists.
# Without --check it edits the files and writes a PR body to $PR_BODY (if set).
# Exit: 0 up to date or updated, 10 newer exists (--check), 1 error.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"
market=.claude-plugin/marketplace.json
check_only=0; [[ "${1:-}" == "--check" ]] && check_only=1

read -r url path old < <(python3 - "$market" <<'PY'
import json, sys
s = next(p["source"] for p in json.load(open(sys.argv[1]))["plugins"] if p["name"] == "pstack")
print(s["url"], s["path"], s["sha"])
PY
)
[[ "$old" =~ ^[0-9a-f]{40}$ ]] || { echo "FAIL: pinned sha '$old' is not a full sha"; exit 1; }

up="$(mktemp -d)"; trap 'rm -rf "$up"' EXIT
git clone -q --filter=blob:none --no-checkout --single-branch "$url" "$up/repo"
new="$(git -C "$up/repo" log -1 --format=%H HEAD -- "$path")"
[[ -n "$new" ]] || { echo "FAIL: no upstream commit touches $path"; exit 1; }

if [[ "$new" == "$old" ]]; then echo "OK: pstack pin $old is the newest upstream commit for $path"; exit 0; fi
git -C "$up/repo" merge-base --is-ancestor "$old" "$new" \
  || { echo "FAIL: pinned $old is not an ancestor of upstream $new (history rewritten?). Review by hand."; exit 1; }

meta() { git -C "$up/repo" show "$1:$path/.claude-plugin/plugin.json" | python3 -c 'import json,sys; d=json.load(sys.stdin); print(d.get(sys.argv[1],""))' "$2"; }
old_v="$(meta "$old" version)"; new_v="$(meta "$new" version)"
new_name="$(meta "$new" name)"; new_lic="$(meta "$new" license)"
[[ "$new_name" == "pstack" ]] || { echo "FAIL: upstream plugin name is now '$new_name'"; exit 1; }
echo "NEWER: pstack $old_v ($old) -> $new_v ($new)"
(( check_only )) && exit 10

log="$(git -C "$up/repo" log --reverse --format='%h %s' "$old..$new" -- "$path")"
count="$(printf '%s\n' "$log" | grep -c .)"
stat="$(git -C "$up/repo" diff --shortstat "$old" "$new" -- "$path")"

sed -i.bak "s/\"sha\": \"$old\"/\"sha\": \"$new\"/" "$market" && rm -f "$market.bak"
grep -q "\"sha\": \"$new\"" "$market" || { echo "FAIL: could not rewrite the sha in $market"; exit 1; }

entry="- pstack pin moved from v$old_v (\`${old:0:7}\`) to v$new_v (\`${new:0:7}\`): $count upstream commits, review the diff before merging."
python3 - CHANGELOG.md "$entry" <<'PY'
import sys
p, entry = sys.argv[1], sys.argv[2]
lines = open(p).read().split("\n")
i = lines.index("## Unreleased")
lines[i+1:i+1] = ["", entry]
open(p, "w").write("\n".join(lines))
PY

if [[ -n "${PR_BODY:-}" ]]; then
  lic_note=""; [[ "$new_lic" == "MIT" ]] || lic_note=$'\n**Licence changed upstream to `'"$new_lic"$'`. Check it before merging.**\n'
  cat > "$PR_BODY" <<MD
Weekly check found a newer pstack in upstream \`cursor/plugins\` (\`$path\`).

| | Version | Commit |
| --- | --- | --- |
| Pinned now | $old_v | \`$old\` |
| This PR | $new_v | \`$new\` |
$lic_note
Upstream diff for the pinned folder: $stat
Compare: ${url%.git}/compare/$old...$new

Upstream commits ($count, oldest first; titles are upstream text):

\`\`\`text
$log
\`\`\`

Before merging: read the compare link, confirm the gate passed, and reinstall locally (\`/plugin marketplace update mystack\`) to try it.
MD
fi
echo "UPDATED: $market and CHANGELOG.md"

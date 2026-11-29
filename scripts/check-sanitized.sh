#!/usr/bin/env bash
# Fails if files contain secrets, personal details or project-specific terms.
# Usage: scripts/check-sanitized.sh [--deny DENYLIST] [PATH...]
#   DENYLIST: one term per line (project, product, client, host and people names).
#   Keep each project's denylist in that project, never in this public library.
#   PATH defaults to the whole repository.
set -uo pipefail

deny=""; args=()
while [[ $# -gt 0 ]]; do   # --deny may come before or after the paths
  if [[ "$1" == "--deny" ]]; then deny="${2:-}"; shift 2; else args+=("$1"); shift; fi
done
set -- "${args[@]+"${args[@]}"}"
root="$(cd "$(dirname "$0")/.." && pwd)"
[[ $# -eq 0 ]] && set -- "$root"
self="scripts/check-sanitized.sh"

patterns=(
  '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}'   # email address
  '/(Users|home)/[A-Za-z0-9._-]+'                    # home-directory path
  '-----BEGIN [A-Z ]*PRIVATE KEY-----'               # private key
  'AKIA[0-9A-Z]{16}'                                 # AWS access key
  '(ghp|gho|ghs|github_pat)_[A-Za-z0-9_]{20,}'       # GitHub token
  'sk-[A-Za-z0-9_-]{20,}'                            # API key
  'xox[abpr]-[A-Za-z0-9-]{10,}'                      # Slack token
  '(password|passwd|secret|api[_-]?key|token)[[:space:]]*[:=][[:space:]]*["'\''][^"'\'' ]{6,}'
)

hits=0
report() {
  if [[ -n "$2" ]]; then echo "FAIL ($1):"; echo "$2" | head -20; hits=1; fi
}
skip=(--exclude-dir=.git --exclude="$(basename "$self")")

for p in "${patterns[@]}"; do
  report "pattern" "$(grep -rInE "${skip[@]}" -e "$p" -- "$@" 2>/dev/null)"
done
if [[ -n "$deny" ]]; then
  [[ -r "$deny" ]] || { echo "FAIL: cannot read denylist $deny"; exit 2; }
  terms=$(mktemp); trap 'rm -f "$terms"' EXIT
  grep -v -E '^[[:space:]]*(#|$)' "$deny" > "$terms"
  [[ -s "$terms" ]] && report "denylist" "$(grep -rInFi "${skip[@]}" -f "$terms" -- "$@" 2>/dev/null)"
fi

if [[ $hits -eq 0 ]]; then echo "OK: no secrets, personal paths or denylisted terms found"; fi
exit $hits

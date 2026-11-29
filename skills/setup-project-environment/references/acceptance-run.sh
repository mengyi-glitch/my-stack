#!/usr/bin/env bash
# acceptance/run.sh: a sketch to adapt. Lock this file together with REQUIREMENTS.md.
# It must do exactly what the evaluator does, from committed files only, and nothing more.
set -euo pipefail

# 1. The contract is unchanged since the owner approved it (tag made at approval).
git diff --quiet requirements-locked -- REQUIREMENTS.md acceptance/ \
  || { echo "FAIL: REQUIREMENTS.md or acceptance/ changed since approval"; exit 1; }

# 2. Only committed files, exactly what the evaluator receives.
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
git clone --quiet "file://$PWD" "$work/repo"
cd "$work/repo"
echo "acceptance run at commit $(git rev-parse HEAD)"   # evidence names the exact revision

# 3. One block per requirement ID, using the evaluator's own commands.
# Example for "the evaluator runs one docker command":
docker compose up --build -d                                     # R1: the one allowed command
curl --retry 30 --retry-delay 4 --retry-all-errors -fsS localhost:8080/health   # R2
docker compose down -v

echo "PASS: all acceptance checks"
# Merge evidence is the CI run of this script on the commit to be merged, not pasted output.
# For a "no other host tool" requirement, run this script in CI on an image that
# has only git, curl and the evaluator's tool installed.

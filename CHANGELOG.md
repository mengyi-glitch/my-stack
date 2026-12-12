# Changelog

Each entry: what changed, the lesson and evidence behind it, and what it removed or replaced. Tag releases (`v0.1.0`, ...) so projects can pin one.

## Unreleased

- Multi-agent repo harness and live CI workflows: added `AGENTS.md`, `CLAUDE.md`, `.clinerules` and `plan.md` so multiple coding agents share one capability ladder, anti-overkill right-sizing rules, locked contracts and task state without carrying chat transcripts across tools. Landed `.github/workflows/gate.yml` (calling mode-644 scripts with `bash` plus `workflow_dispatch`) and `.github/workflows/update-pstack.yml` locally (remote cloud agents could not write `.github/workflows/`), removed `ci/gate.yml`, and synced `README.md` Layout with the actual tree.

- Added `banana-mode`, a manual-only entry skill (`/mystack:banana-mode`) that restates the goal, routes the request to the matching skill and part, and holds the rules shared by all five (locked done check, evidence, separate judges, owner decisions, Not wanted). Modelled on the role of pstack's poteto-mode, written fresh; no pstack text copied. Adds no always-on context, since it loads only from its slash command. Replaces nothing.

- Weekly pstack update: `.github/workflows/update-pstack.yml` runs `scripts/update-pstack-pin.sh` every Monday (or by hand) and, when upstream has a newer pstack commit, opens one PR moving the pin and adding a CHANGELOG line, then starts the gate on it. CI moved from `ci/gate.yml` to `.github/workflows/gate.yml` so it runs, with a manual trigger added.

- External AI review pass (critique checked against these files by an independent reviewer). Checks name a near-miss to reject; merge evidence is the CI run on the merged commit; Reviewer keeps proven regressions outside the done check, SIMPLIFY replaced by one RISK finding; promotion reviewed locally before any public push and the scan covers commit and PR text; metrics given denominators and task IDs; requirements not yet due are pending, not failing; reversals no longer count required reverts; owner-decision guard asks before building an alternative; red-then-green for fixes; check scripts and CI locked; golden tasks stay private; lint budget 120 lines. Fixed: promotion gate passed `--deny` in an order the script ignored.

- Initial library: five core skills (clarify-requirements, setup-project-environment, create-agent-team, reflect, keep-context-lean) with reference files; case studies; guards registry; promotion and sanitization gate; marketplace listing this plugin and pstack (pinned upstream commit).

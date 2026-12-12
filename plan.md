# plan.md

State as of 2026-12-13. Rules and roles: [AGENTS.md](AGENTS.md).

## Goal

Get trustworthy, low-slop AI code with minimal human review, as a closed control loop: a locked "done" is the reference, checks are the sensors, only measured error changes the skills. Loop must be critically damped: not timid, not thrashing.

This repo is the shared library for that loop: one Claude Code plugin (`mystack`) that every new project installs, so projects start with the skills preloaded. General lessons flow back here through a gate; project-specific skills, names and data stay in their project.

## Constraints

- Public repo. Nothing project- or client-specific, no secrets, emails or home paths (`scripts/check-sanitized.sh`).
- One repo for shared skills (not library + template). Small skills, one job each, loaded on demand.
- SKILL.md under 120 lines, description at most 1024 chars; detail goes in `references/` (`scripts/lint-skills.sh`).
- pstack (Lauren Tan, MIT, `cursor/plugins`) is the main reference. Credit it; copy none of its files.
- Agents propose; only the owner merges, and only the owner changes locked requirements or decisions.
- Remote/cloud agent tools cannot write `.github/workflows/`. A local agent or the owner adds those files.

## Decisions (owner-made, do not change without asking)

1. Evidence-first pstack flow is the backbone. Per-task functional roles (Lead, Explorer, Implementer, Reviewer, Auditor), not a standing team of job titles. Writers share context; judges do not.
2. Reviewer findings must be proven by a run. Reviewer keeps proven regressions plus one RISK finding; no "list better approaches".
3. Project requirements are locked (`REQUIREMENTS.md`, R-IDs, Evaluator section) and checked every task. Personal asks are per task unless the owner says "each time" (then `STANDING.md`).
4. Acceptance checks copy the evaluator exactly (`acceptance/run.sh` from a fresh clone). Each check names a near-miss it must reject.
5. Owner decisions live in `docs/DECISIONS.md`. On contrary evidence: keep the chosen approach working, show evidence and comparison cost, ask once, build the alternative only on a yes.
6. Rejected outputs go on a "Not wanted" list in `STANDING.md` and are never re-offered. No synthetic-data demos as proof.
7. Stuck rule: cause before edit, one cause per change, stop after two failed attempts, then a read-only stuck brief in a fresh context.
8. Fix repeated mistakes in code (check, test) before text (skill line).
9. pstack pin is a full commit sha (upstream has no tags); version read from that commit. Updated weekly by PR.
10. Promotion to this repo: lesson seen in two projects, names nothing project-specific, owner reads the exact patch and PR text locally before any push.
11. Loop metrics: first-pass acceptance (headline), escapes after merge, corrections per task, cost per accepted task.

## Repo map

| Path | Role |
| --- | --- |
| `.claude-plugin/plugin.json` | Plugin `mystack`, no version (installs track commits) |
| `.claude-plugin/marketplace.json` | Marketplace `mystack`: `mystack` (`./`) and `pstack` (git-subdir `harness/pstack/claude-code`, sha `4d5593e`, v0.15.49) |
| `skills/banana-mode/` | Manual-only entry router (`disable-model-invocation: true`): route table to the five skills plus cross-skill rules |
| `skills/clarify-requirements/` | Parts A brief, B extract quoted requirements, C requirements changed, D stuck brief. Refs: task-brief, stuck-brief, requirements-file |
| `skills/setup-project-environment/` | Gates, Stop hook, CI, locked requirements, verify skill, inbox. Refs: project-files, acceptance-run.sh, verify-app |
| `skills/create-agent-team/` | Smallest team, role prompts, isolated judges, rerun findings. Refs: role-catalog, team-setup-prompt |
| `skills/reflect/` | Inbox to ranked proposals; damping counters; promotion. Refs: damping, promotion-gate |
| `skills/keep-context-lean/` | Measure cost, one cause, one mitigation, record. Ref: file-formats |
| `scripts/lint-skills.sh` | Frontmatter, name = folder, budgets, refs exist; then runs check-sanitized |
| `scripts/check-sanitized.sh` | Secret/email/home-path patterns; `--deny FILE` project denylist |
| `scripts/update-pstack-pin.sh` | Moves pstack pin to newest upstream commit; `--check` mode |
| `.github/workflows/gate.yml` | CI gate: `bash scripts/lint-skills.sh` and `claude plugin validate` (PR, push to `main`, `workflow_dispatch`) |
| `.github/workflows/update-pstack.yml` | Weekly Monday / manual check running `scripts/update-pstack-pin.sh`, opening one PR and starting `gate.yml` |
| `AGENTS.md`, `CLAUDE.md`, `.clinerules`, `plan.md` | Shared multi-agent workflow, priority ladder, local-worker rules and live repo state |
| `docs/how-it-works.md`, `docs/case-studies.md` | Loop model, six rules, runbook; four failure cases (generic) |
| `GUARDS.md` | Mistake class, guard, enforcer, first seen |
| `golden/README.md`, `prompts/README.md` | Golden-set format (invented fixtures only); index of prompt templates |

Per-project files the skills create (never in this repo): `REQUIREMENTS.md`, `acceptance/run.sh`, `STANDING.md`, `docs/DECISIONS.md`, `docs/MAP.md`, `HANDOFF.md`, `scripts/check.sh` + Stop hook, `.claude/skills/verify-app/`, `.claude/learnings/INBOX.md`, `golden/`.

## Interface contracts (`architect`)

1. **SKILL.md**: starts with `---` frontmatter; `name` equals folder name; `description` non-empty, at most 1024 chars; file under 120 lines; every `` `references/x` `` it names exists in its folder.
2. **`scripts/check-sanitized.sh [--deny FILE] [PATH...]`**: `--deny` may come before or after paths; default path is repo root; exit 0 clean, 1 hit, 2 unreadable denylist. Skips `.git` and itself.
3. **`scripts/lint-skills.sh`**: no args; exit 0 only if every skill passes contract 1 and check-sanitized passes.
4. **`scripts/update-pstack-pin.sh [--check]`**: reads the `pstack` entry of marketplace.json; sha must be 40 hex. `--check`: exit 0 up to date, 10 newer exists. Without it: edits marketplace.json and CHANGELOG, writes PR body to `$PR_BODY` if set. Exit 1 on error.
5. **Scripts are mode 644 in git.** Callers (CI, agents) run them as `bash scripts/<name>.sh`.
6. **marketplace.json** keeps two plugins, `mystack` and `pstack`; pstack source stays `git-subdir` with a full sha.
7. **banana-mode route table** names only skills and parts that exist. Renaming a skill or part means updating that table in the same change.
8. **CHANGELOG entry** per change: what changed, lesson and evidence, what it removed or replaced.

## Task split

Done:
- [x] Initial library: five skills with references, docs, GUARDS, golden/prompts READMEs, lint and sanitization scripts (`c83d411`)
- [x] External AI review pass applied (near-miss per check, RISK finding, ratchet for requirements not yet due, owner-decision guard asks first, lint 120 lines; `--deny` order bug fixed)
- [x] Weekly pstack pin script (`5a4d020`)
- [x] `banana-mode` entry router (`e1f0237`), merged to `main` via PR #1 (`f345b40`)
- [x] Workflow files drafted outside the repo: `gate.yml` (calls scripts with `bash`, adds `workflow_dispatch`) and `update-pstack.yml`

Core [Sonnet]:
- [x] Add `.github/workflows/gate.yml` and `.github/workflows/update-pstack.yml` from the owner's drafts; delete `ci/gate.yml`. Needs a local agent or the owner (remote tools can't write there)
- [ ] After CI lands: confirm the gate runs green on a PR and record it under Verification Proof
- [ ] Test once whether a plugin enabled in project `.claude/settings.json` loads in a Claude cloud session without an interactive install
- [x] Make README "Layout" and CHANGELOG match the tree (both claim `.github/workflows/` already holds CI)

Isolated [Qwen]:
- [ ] `tests/check-sanitized.test.sh`: planted email, home path and denylist term each fail; `--deny` before and after paths both work; clean tree passes
- [ ] `tests/lint-skills.test.sh`: a temp skill with mismatched name, 120+ lines, or missing reference each fails
- [ ] `golden/G00-example.md`: one invented fixture in the format of `golden/README.md`

Owner only (not agent tasks): choose a LICENSE; enable "Allow GitHub Actions to create and approve pull requests"; decide which copy of the skills wins (account skills vs this plugin; repo skills are now newer); tag `v0.1.0`.

## Known issues / blockers

- Two copies of the five skills (claude.ai account and this plugin) compete in one session until one is turned off. The repo copies include review-pass changes the account copies lack.
- Plugin loading in cloud sessions is unverified.

## Next exact step

Owner's week 1 baseline: run ten real tasks on one project with the plugin installed and no tuning, recording per task first-pass acceptance, corrections, escapes and cost. Then freeze those tasks as that project's `golden/` set (kept private there). Week 2: golden set plus first `reflect`.

In this repo, meanwhile: push `chore/multi-agent-housekeeping` and confirm `.github/workflows/gate.yml` runs green on the PR, while `Isolated [Qwen]` tasks add the script unit tests and golden example fixture.

## Verification proof

Only checks that ran. Anything not listed is unverified.

| Date | Check | Result |
| --- | --- | --- |
| 2026-11-29 | `claude plugin marketplace add` + `install` of `mystack` and `pstack` (recorded in project notes) | Both installed cleanly |
| 2026-12-12 | `bash scripts/lint-skills.sh` on `f345b40` working tree | Exit 0: `skills: 6, description chars in total: 1382`, `OK: skills lint passed` |
| 2026-12-12 | `bash scripts/check-sanitized.sh` | Exit 0: `OK: no secrets, personal paths or denylisted terms found` |
| 2026-12-12 | `wc -l skills/*/SKILL.md` | Largest 68 lines (budget 120) |
| 2026-12-13 | `bash scripts/lint-skills.sh` & `bash scripts/check-sanitized.sh` on `chore/multi-agent-housekeeping` | Exit 0: `skills: 6, description chars in total: 1382`, `OK: no secrets, personal paths or denylisted terms found`, `OK: skills lint passed` |
| 2026-12-13 | `claude plugin validate .` & `claude plugin validate .claude-plugin/marketplace.json` | Exit 0: `Validation passed with warnings` (expected warnings: no version/author by design, missing LICENSE pending owner choice) |

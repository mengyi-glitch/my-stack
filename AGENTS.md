# AGENTS.md

Rules for every agent in this repo. State, decisions and tasks live in [plan.md](plan.md). Read both before acting.

This repo is the `mystack` Claude Code plugin: skills, reference files, shell scripts, docs. It is public. No application code.

## Workflow (pstack)

`how -> architect -> tdd -> verify at runtime -> unslop`

| Step | Owner | Output | Exit gate |
| --- | --- | --- | --- |
| `how` | Repo Explorer | Facts with `file:line`, marked `(inferred)` or `NOT FOUND` when not read | Planner can name every file the task touches |
| `architect` | Technical Manager | Contract changes in plan.md "Interface Contracts", file ownership per worker | Contracts written before any code |
| `tdd` | Lead Coder, Token-Saver Worker | Failing check first, then the change | Check shown red, then green |
| verify at runtime | Coordinator & Verifier | Commands run and their output | All gates in plan.md "Verification Proof" pass on the final tree |
| `unslop` | Lead Coder, checked by Verifier | Dead text, filler, duplicate rules removed | No SKILL.md over budget, no unrequested extras |

## Team routing & model priority

Global capability ladder (prefer higher tiers when ambiguity/risk warrants it; **down-shift when a higher tier is overkill**):
`GPT-6.3 Astra (6.2 Astra)` > `Gemini 4 Carbon` > `Opus 5.5` = `Gemini 4 Neon` > `Gemini 4 Hydrogen` = `Sonnet 5.5` > `Local Qwen`

Minimum effort floor for every role: `Medium` (`High` for Planner, `Carbon`, complex `architect` boundaries, and deep QA). Prioritize **Antigravity** Claude pools before **Claude Code** pools.

| Role | Default model (right-sized) | Fallback cascade (follows ladder) | Effort / scope |
| --- | --- | --- | --- |
| Planner | GPT-6.3 Astra / 6.2 Astra (Codex) | Gemini 4 Carbon → Opus 5.5 = Gemini 4 Neon | `High` (`X-high` for ground-up design). Splits work, owns plan.md task list |
| Technical Manager (`architect`) | Gemini 4 Carbon (2-fail / hard escalations) / Opus 5.5 (Antigravity) | Opus 5.5 (Claude Code) = Gemini 4 Neon | `Medium`/`High`. Contracts, file ownership, takes every 2-fail escalation |
| Complex Core Coder | Opus 5.5 (Antigravity) = Gemini 4 Neon (Antigravity) | Opus 5.5 (Claude Code) → Sonnet 5.5 | `Medium`/`High`. Cross-module or ambiguous core changes |
| Lead Coder (`tdd`, clear-spec slices) | Sonnet 5.5 (Antigravity) | Sonnet 5.5 (Claude Code) = Gemini 4 Hydrogen → Gemini 4 Neon | `Medium` (Tier 1–3 is overkill once contracts are locked). `Core [Sonnet]` tasks & merging worker output |
| Coordinator & Verifier | Gemini 4 Neon (Antigravity) | Opus 5.5 (Antigravity) → Gemini 4 Hydrogen = Sonnet 5.5 | `Medium`, `High` for deep UI/QA. Assigns tasks, runs gates, records proof. Never writes the code it verifies |
| Repo Explorer (`how`) | Gemini 4 Hydrogen (Antigravity) *(Neon if deep trace needed)* | Sonnet 5.5 | `Medium` (Tier 1–3 is overkill for broad scans). Read-only, never edits |
| Token-Saver Worker | Local Qwen (Cline) | Gemini 4 Hydrogen | n/a (cloud tiers are overkill). `Isolated [Qwen]` tasks only: one file per task, single-file edits and unit tests |

## Rules

1. **Parallel work never shares files.** Each parallel task gets a disjoint file set or its own git worktree. The Technical Manager assigns the files.
2. **Commit only after verified gates.** Run the gates in plan.md, paste command and output, then commit. Never commit or push to `main` directly; branch and open a PR.
3. **Two failed fix attempts: stop.** Revert to the last green commit and escalate to the Technical Manager with a read-only diagnosis (inputs, failing check with numbers, fixed constraints, evidence). No third edit.
4. **Evidence or it did not happen.** Every "done" and every review finding carries a command and its output. Label anything else `(inferred)`.
5. **Owner decisions hold.** Never change an item in plan.md "Decisions". If evidence favours another approach, show it and ask the owner once.
6. **Gates and contracts are locked.** Never edit `scripts/lint-skills.sh`, `scripts/check-sanitized.sh`, CI files or a contract to make a check pass, unless the task is that change.
7. **Public repo.** No secrets, emails, home-directory paths, or client, course, product or project names. `bash scripts/check-sanitized.sh` must pass.
8. **Deliver what was asked.** Offer an extra in one line; do not build it.

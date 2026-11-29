---
name: "setup-project-environment"
description: "Use when starting a project or when it has no reliable way to check AI output: adds gates, a done-blocking hook, CI, locked requirements with an evaluator-copy acceptance check, and a verify skill."
---

# Set up the project environment

Build the sensors before the features. Everything you create stays in this repository.

## Steps

1. **Find the real commands.** Read the manifest and config files. Record the repository's own test, lint, type-check, build and run commands. Never invent one. If one is missing, add the smallest standard tool for this stack and say so.
2. **Fast gates.** Write `scripts/check.sh`: type-check or build, then lint, then tests, stopping at the first failure. Where the stack supports it, add lint rules for unused code, duplication and empty catch blocks.
3. **Block "done".** Add a Stop hook that runs `scripts/check.sh`, using the hook format in the current Claude Code docs, and a CI job that runs the same script.
4. **Outside judge?** If the user names a marker, client or rubric, use the clarify-requirements skill (part B) to draft `REQUIREMENTS.md` with an Evaluator section, then stop for the user's approval. With no outside judge, go to step 6.
5. **Acceptance check.** After approval, write `acceptance/run.sh`, starting from `references/acceptance-run.sh`. It clones only committed files into an empty folder, runs exactly the commands the evaluator will run and nothing else, checks each requirement's result, and fails if `REQUIREMENTS.md` or `acceptance/` differ from the approved commit. It should fail now. Run it as a CI job too. Then lock those paths, `scripts/check.sh`, test and lint config, and the CI workflow: deny agent edits to them, add them to CODEOWNERS, and ask the user to tag the approved commit and protect that tag on the host.
6. **Verification skill.** Write `.claude/skills/verify-app/SKILL.md` for this app from `references/verify-app.md`, with five headings: Launch (the exact command and how to tell the app is usable), Doctor (one read-only health check), Drive (real commands or selectors from this repository), Evidence (what to capture and where), Cleanup. Add one file per feature under `features/` as features appear.
7. **Memory files.** Write a `CLAUDE.md` of at most 20 lines: the commands, "show the command and its output before saying done", "append a tagged lesson to the inbox when corrected or when a check catches a mistake", and the three working rules below. Create `.claude/learnings/INBOX.md`, `STANDING.md` (with a "Not wanted" heading), `docs/DECISIONS.md` (with an "Owner decisions" heading) and `.claude/roles.md`, each with a one-line format note. Starting contents, and the `.claude/settings.json` that enables this shared plugin for everyone who opens the project, are in `references/project-files.md`.
   - "For a bug, state the cause and its evidence before editing. One cause per change. After two failed attempts, stop, return to the last passing commit and apply clarify-requirements part D."
   - "Never change or bypass an owner decision in docs/DECISIONS.md. If evidence favours another approach, keep the chosen one working, show the evidence you have and ask."
   - "Never produce or offer anything listed under Not wanted in STANDING.md. Deliver what was asked, and offer an extra in one line."
8. **Prove the sensors.** For each gate, plant one small fault, show the gate failing, remove the fault, and show it passing. Run verify-app once from start to end. A gate never seen failing is not finished.

## Report

List what was created, the fail-then-pass output for each gate, and what could not be automated and why. Record the setup as the first inbox entry.

## Rules

- Never weaken or delete an existing check.
- Never edit `REQUIREMENTS.md` or `acceptance/` after approval.
- Use the project's own tools before adding new ones.

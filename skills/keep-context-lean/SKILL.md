---
name: "keep-context-lean"
description: "Use when token cost or rereading grows as a project gets larger, when one task used far more tokens than usual, or when preparing a project for long work: measures cost, diagnoses the cause, tries and records mitigations."
---

# Keep context lean

Stop token cost from growing with the project. Measure first, then cut the biggest cost. Never cut a check or a locked requirement to save tokens.

## 1. Measure

- Read `docs/MITIGATIONS.md` first if it exists, and apply any recorded fix that matches.
- The size of everything loaded in every session: CLAUDE.md files, rules without `paths`, skill descriptions, tool lists.
- From recent sessions or the inbox: which files were re-read most, which commands printed the most output, and how many corrections and redo rounds each task took.
- Report the five largest costs. Rework usually leads, and its fix is a clearer brief and better checks, not shorter files.

## 2. Build or refresh three small files

Layouts for these files and for `docs/MITIGATIONS.md` are in `references/file-formats.md`.

- `docs/MAP.md`, about 60 lines: one line per module or folder with what it owns, its entry file and where its tests are. Pointers only. Verify that every path exists. For a large project, write one map of areas plus one map per area, read only when that area is touched.
- `docs/DECISIONS.md`, append-only: date, decision, reason, what it replaced, one line each. Agents read it in place of re-deriving or reopening a decision.
- `HANDOFF.md`, under 30 lines, rewritten at the end of each session: done, in progress, next step, open questions, commands to run first.

Add to CLAUDE.md: "Start by reading docs/MAP.md and HANDOFF.md. Read other files only when the task needs them."

## 3. Cut always-on context

- Move anything not needed in almost every session out of CLAUDE.md into a path-scoped rule, a skill or a reference file.
- Delete rules the model follows anyway and rules a check already enforces.
- Make rarely used skills manual-only.

## 4. Make tools quiet

- Checks print failures only, with one summary line on success.
- Cap long output at the first failure plus counts. Write the full log to a file and print its path.

## 5. Working rules to add, only where missing

- Search first, then read the matching range. Do not read a whole file to find one function.
- One task per session. Start fresh after a task, or after correcting the same thing twice.
- Send bulk reading to a read-only subagent that returns under 200 words with file references. Use one only when that reading would otherwise sit in the main context for the rest of the task.
- Use the smallest team, and the cheapest model that passes the checks, for exploration and mechanical work.
- Update `HANDOFF.md` before a long task, before the context is compacted and at the end of a session.
- Do not edit CLAUDE.md or skills in the middle of a session.

## 6. Keep it true

- `MAP.md` and feature files change in the same commit as the code they describe.
- Add a CI check that fails when `MAP.md` names a path that no longer exists.

## 7. When one task costs far more than usual

Run this when a task costs more than about twice the project's usual, or when the user asks why it used so much.

1. **Diagnose.** Name one main cause with evidence: rework, rediscovery, always-on context, a long session, noisy tool output, oversized reads or team overhead. Evidence means which files were re-read, which command flooded the context, and how many redo rounds there were. Where no token count is visible, use turns taken, files read and lines of tool output.
2. **Look it up.** Check `docs/MITIGATIONS.md`. If the cause has a fix marked as worked, apply it and note that the cause came back.
3. **Try one.** Otherwise propose up to three mitigations. Apply one that can be undone, and state the saving you expect.
4. **Measure.** Compare the next three similar tasks. Reject a mitigation that lowers first-pass acceptance, whatever it saves.
5. **Record.** Write it in `docs/MITIGATIONS.md`: the cause, the signal that identifies it, the mitigation, the numbers before and after, and its status (trial, worked or failed). Keep failed entries so they are not retried.
6. **Promote.** If it worked and names nothing specific to this project, add an inbox entry tagged `scope: global-candidate`, so it can be proposed for the shared library.

## Report

The size of always-on context before and after, the files created, the largest costs that remain, any mitigation tried with its numbers, and one number to track from now on: cost or tokens per accepted task.

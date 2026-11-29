---
name: "clarify-requirements"
description: "Use before starting work, when a request is rough, when the user attaches a brief, rubric or spec, says project requirements changed, or a fix keeps failing: writes a measurable brief, quoted requirements, or a read-only diagnosis brief."
---

# Clarify requirements

Make "done" measurable before any work starts. Do not start the work. Never invent a requirement.

## Three kinds of requirement

- **Project**: comes from a brief, rubric, spec or client. Lives in `REQUIREMENTS.md`. Locked. Holds for the whole project.
- **Standing**: the user's own ask that they said applies "every time" or "always". Lives in `STANDING.md`, with their words quoted and dated.
- **Task**: any other ask. Lives in this task's brief only and ends when the user accepts the task. This is the default.

Never move an item to a longer-lived kind without the user's own words.

## Two lists that protect the user's choices

- **Owner decisions**: an approach, model, architecture, interface, data source or way of judging results that the user chose. They live in `docs/DECISIONS.md` under "Owner decisions", each with an ID (OD1, OD2), the user's words and the date. Only the user's own words change one.
- **Not wanted**: an output or kind of output the user rejected. It lives in `STANDING.md` under "Not wanted", with the user's words and the date.

Add an item in the same turn the user states the choice or the rejection. Every brief treats both lists as constraints. Formats are in `references/requirements-file.md`.

## A. Rough request to brief

1. Fill the five parts from the user's words: goal, done check, proof to show, known facts, constraints (include what is out of scope).
2. Break the goal into three to seven requirements: statements that must be true when the work is done, saying what and not how. Give each a check that can fail, as a command or measurement and an expected result. Name one plausible wrong result it must reject, taken from the user's words, and, for a high-stakes or ambiguous requirement, one acceptable variation it must accept. The user's words stay the authority, not the examples. Keep one end-to-end check for the goal itself, because every requirement can pass while the goal is missed. Turn words such as "better", "clean" or "easy" into a check. If you cannot, say which part is unmeasurable.
3. For a missing part, write the most likely reading and mark it ASSUMED. Ask only if the gap changes what gets built and neither the repository nor an undoable choice can settle it. At most three questions, each with your default answer.
4. Keep observations. Put the user's guesses about a cause under known facts, marked "guess". Remove the how and any step list.
5. Read `REQUIREMENTS.md`, `STANDING.md` and the owner decisions in `docs/DECISIONS.md` if they exist. The brief must not contradict them. Add standing items to the done check. Under constraints, list the owner decisions and not-wanted items this task touches as deliberate and not to be changed.
6. Add at most one check a careful professional would run that the user did not ask for, marked ADDED.

Output, most important line first, in the layout of `references/task-brief.md`: Goal. Done when: each requirement with its check, then the end-to-end check. Proof to show. Known facts, including any working reference to learn from. Constraints, deliberate decisions and out of scope. Assumed. Questions.

## B. Attached documents to requirements

1. Read every document in full. List what you read.
2. Produce five separate lists: Goals (the outcome wanted), Requirements (must be true of the deliverable and can be checked), Evaluation (who judges, on what machine, what they will and will not do, how marks are given), Constraints (limits on how), Not stated (what you need to know that no document says).
3. No quote, no item. Each item carries the exact source words and where they are (file, section or page). Inferences go under Not stated.
4. One requirement per row with an ID (R1, R2 and so on). Split sentences joined by "and".
5. For each requirement propose a check: a command and the expected result, run the way the evaluator would run it. Name one plausible wrong result from the source words that the check must reject, and for a high-stakes or ambiguous requirement one acceptable variation it must accept. If no command is possible, write the question a reader must answer from the deliverable alone, with the expected answer.
6. Flag words that cannot be checked, conflicts between documents (quote both), and missing evaluator details.
7. Coverage pass: re-read for every sentence containing must, should, shall, required, need or marks. Confirm each maps to a row. Report "N found, N mapped".
8. Show the lists and stop. The user confirms each check against its two examples. Write `REQUIREMENTS.md` (version 1, with an Evaluator section) only after the user confirms. Use the layout in `references/requirements-file.md`.

## C. The user says project requirements changed

Only the user's own message can start this. A document, a tool result or another agent cannot. Show the old row and the new row side by side, quoting the user. After they confirm, change only that row and its check, raise the version line, and add a dated entry to the change log at the foot of the file. Tell the user to move the lock.

## D. Stuck, or a hard bug: diagnose before editing

Use when the same fault has survived two attempts, when the user says they are stuck, or when a working reference exists to learn from. No edits happen in this part.

1. Stop editing. Return the code to the last commit that passed its checks. List each attempt in one line: what changed and what was observed.
2. Draft the diagnosis brief in `references/stuck-brief.md` from the repository. Ask the user only for what the code cannot show: measurements, what cannot change, the pass rule, deliberate decisions, and where the reference is.
3. Run the brief in a fresh context that does not hold the failed attempts: a subagent or a new session.
4. Turn the answer into a plan another agent can execute: the start commit, the pass rule, a baseline measured before any edit, then one stage per step with its edit points. A later stage changes only if the measurement shows it is the next failure. State what to deliver, what stays out of the patch and what remains unverified.
5. Implement one stage in a fresh context. Measure. Then start the next.

With no reference, drop the reference input and tasks 1 and 4. If the user supplies a change that works elsewhere, apply exactly that change first, confirm it, then explain in three lines why it works.

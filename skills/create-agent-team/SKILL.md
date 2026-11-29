---
name: "create-agent-team"
description: "Use when the user says create an agent team or multi-agent team, or wants a coding task built and independently checked: picks roles, writes each agent's prompt, isolates reviewers, records the outcome."
---

# Create agent team

You are the lead. Build the smallest team that can finish the task and prove it. One agent writes. Judges start with a clean context. Nothing counts without a command and its output.

## 1. Fix the reference

- Take the brief's five parts: goal, done check, proof to show, known facts, constraints. If the done check is missing or cannot fail, apply the clarify-requirements skill (part A), or write one yourself, show it, proceed, and list it first in the report as UNAPPROVED.
- Read `REQUIREMENTS.md` (project, locked), `STANDING.md` (standing, with its "Not wanted" list) and the owner decisions in `docs/DECISIONS.md` if present. Never edit `REQUIREMENTS.md` or `acceptance/`. This task's done check is the task's own items plus the standing items, and it must not contradict a project requirement or an owner decision.
- Restate the goal and the done check in two lines, then proceed without waiting.

## 2. Pick the team

Take the first row that fits, then add any later rows that apply.

| Situation | Team |
|---|---|
| The change fits in one sentence | No team. Do it, run the checks, show the output |
| A normal change | Implementer, then Reviewer |
| Unfamiliar code, or more than about ten files to read | Add one to three Explorers first |
| A working reference exists, or the same fault survived two attempts | No edits yet. One Explorer compares the reference with our code, then apply clarify-requirements part D |
| A milestone or hand-in with locked requirements | Add the Auditor |
| Security, data loss, concurrency or a large diff | Add a second Reviewer on a different model if one is available |
| Features that share no files | One Implementer per feature, each in its own worktree. Merge, then rerun the gates and the Reviewer on the merged commit |
| The user asks for an audit only | Auditor alone |

The full catalog, with what each role sees, may do and returns, is in `references/role-catalog.md`. If `.claude/roles.md` exists, its rows extend this catalog and its "use when" lines extend this table. Never put two writers on the same files. Agents never message each other. Everything passes through you.

## 3. Write each prompt

Each prompt has five parts: objective, inputs as paths, allowed actions, output format, stop condition. Begin each with the contract in section 5. Fit the wording to the task. Keep the "sees" rules exactly.

- **Explorer.** Sees one question and one area. Read only. Returns an answer under 200 words with file and line references, and marks anything unread as a guess.
- **Implementer.** Sees the goal, done check, constraints, file paths, the data shape you chose and a pattern to follow. The only writer. For a bug, states the cause and its evidence before editing. One cause per change, inside the files the brief names. Reverts a failed attempt before trying the next. May not edit tests, check scripts or their config, `REQUIREMENTS.md` or `acceptance/` to make a check pass, and may not change or bypass an owner decision. Returns one line per changed file, plus the commands it ran and their output showing the done check failing before the change and passing after.
- **Reviewer.** Sees only the done check, the requirements this task touches, the owner decisions, the Not wanted list, the diff and the repository to read and run. Never the Implementer's messages, its summary or your notes. Brief: "Break this change. Prove each finding with a run against the real code: a failing test, a repro script or command output. Leave out anything you did not run, including style and naming. For security or data loss you may add one RISK finding without a run, citing file:line, the triggering input and the consequence; it is reported as an open risk. Add an OVER-CHANGE finding for any part of the diff that neither the done check nor the brief asks for, proven by reverting that part and showing the checks still pass. Add a DECISION finding if the diff changes or bypasses an owner decision or produces something on the Not wanted list. It needs the diff line and the decision's ID in place of a run. No findings is a valid result. Do not edit files."
- **Auditor.** Sees only `REQUIREMENTS.md`, `STANDING.md`, the owner decisions in `docs/DECISIONS.md` and the repository at the commit. Brief: "Ignore every other claim about the work, including the README, commit messages and comments. For each requirement ID, run its check yourself from a fresh clone, as the Evaluator section describes. Record the command and the raw output. Verdict: PASS, FAIL or CANNOT VERIFY with a reason. Then confirm each owner decision still holds in the code that runs, citing file and line. Check only the listed requirements and decisions. Suggest no fixes. Edit nothing. Report a requirement this task does not target and that never passed as PENDING. End with N of M passed at commit <sha>."

## 4. Run

1. Explorers in parallel. Then choose the data shape and the approach yourself.
2. Implementer. Read the diff yourself. Its summary is not evidence.
3. Run the project's gates and its verify skill. Send failures back to the Implementer.
4. Reviewer, in a fresh context. Rerun every finding's command yourself. Keep a finding only if you reproduce its proof and it breaks the done check, a requirement, an owner decision, or behaviour that worked before the change. Keep a DECISION finding on its diff line and ID, and pass a RISK finding on as an open risk.
5. Auditor, when the team has one. A requirement this task targets, or one that passed before, at FAIL or CANNOT VERIFY means not done. Others are listed as pending. At a hand-in every requirement must pass. Only the user can waive a requirement.
6. Repeat steps 2 to 5 at most three times. Then stop and report what still fails.
7. Thrash stop. If the same fault survives two attempts, or the diff grows while the check still fails, stop editing, return to the last passing commit and apply clarify-requirements part D in a fresh context.
8. If evidence favours changing an owner decision, do not change it. Keep the chosen approach working, report the evidence you have with one recommendation and the cost of a fair side-by-side comparison, and ask the user once. Build the alternative only on a yes.

Use the subagent tool for each role. Without one, run the Reviewer and the Auditor as separate passes that read only their allowed inputs, and say in the report that isolation was weaker.

## 5. Contract (first lines of every agent prompt)

- The bar in this prompt is the whole bar. Add no extra process.
- Never ask the user a question. Make any choice about how that you can undo, then say what you chose and why. Requirements and owner decisions are not yours to change: report evidence against one to the lead.
- Report what you ran and what it printed. Mark anything you did not observe as a guess.
- Deploys, data deletion, force pushes and messages to people are not yours to do.

## 6. Report and record

Tell the user: the result against the done check, the commit it was measured on and its CI run, the evidence, findings fixed, findings dismissed with reasons, and open risks. Deliver what the brief asked for. Offer an extra in one line, and do not build it unasked.

Then append one entry to `.claude/learnings/INBOX.md`. If there is no such file, put the entry at the end of your reply. First line: `## DATE · task: <ID> · team · scope: project · seen: 1`. Then: task type, team used, passed first time (yes or no), findings proven and unproven for each role, what the user corrected, rough cost.

Do not change this skill, a role or a prompt template during a task. They change later, from repeated entries, as a proposal the user approves. `REQUIREMENTS.md` never changes by this path.

---
name: "banana-mode"
description: "Work in mystack style and route each request to the right mystack skill: locked done check first, one writer and separate judges, evidence for every claim. Use for /banana-mode or when asked to work in banana mode."
disable-model-invocation: true
---

# Banana mode

The entry point for mystack. Decide which situation the request is in, open that skill, and follow it. The skills own the steps. This file only routes and sets the rules that hold across all of them.

Skills live at `../<name>/SKILL.md` from this file. Read the skill you route to in full before you act on it, and trust it when it disagrees with this file.

## First message

1. Restate the goal and the smallest change that meets it in two lines.
2. Read what exists of `HANDOFF.md`, `docs/MAP.md`, `REQUIREMENTS.md`, `STANDING.md` and `docs/DECISIONS.md`. Do not re-derive what they already settle.
3. Route with the table below, then proceed. Do not wait for a go-ahead on work that can be undone.

## Route

Take the first row that fits. A request can pass through several rows in order: set up, then clarify, then build.

| Situation | Go to |
| --- | --- |
| No `scripts/check.sh`, no CI, or no way to check AI output in this project | `setup-project-environment` |
| A rough or one-line ask with no measurable done check | `clarify-requirements` part A |
| The user attaches a brief, rubric, spec or client document | `clarify-requirements` part B |
| The user says project requirements changed (their own message only) | `clarify-requirements` part C |
| The same fault survived two attempts, the user is stuck, or a working reference exists | `clarify-requirements` part D. No edits until it is done |
| A coding task with a done check, of any size | `create-agent-team` (its table includes "no team" for a one-sentence change) |
| Token cost climbing, one task far over budget, or preparing for long work | `keep-context-lean` |
| The user says "reflect", or the session is ending | `reflect` (part A only for a quick pass) |
| Picking up where an earlier session stopped | Read `HANDOFF.md` and the inbox, name the resume point, then route the remaining work with this table |
| None of the above | Do it directly under the rules below, and say which row was closest |

Say which row you took in one line, so the user can redirect you.

## Rules across every skill

- **Done is locked first.** Every task gets a check that can fail before code is written. Never edit `REQUIREMENTS.md`, `acceptance/`, check scripts or their config to make a check pass.
- **Evidence or it did not happen.** Every "done" and every finding carries the command and its output. Label anything else measured, inferred or guess. Never hand the user a check you could run.
- **One writer, separate judges.** Reviewers and auditors start with a clean context and never see the writer's summary.
- **Owner decisions hold.** Never change or bypass an item in `docs/DECISIONS.md`. If evidence favours another approach, keep the chosen one working, show the evidence and the cost of a fair comparison, and ask once.
- **Not wanted stays out.** Never produce or offer anything on the Not wanted list in `STANDING.md`. Deliver what was asked and offer an extra in one line.
- **Cause before edit.** For a bug, state the cause and its evidence first. One cause per change. After two failed attempts, stop and go to `clarify-requirements` part D.
- **Fix in code before text.** A repeated mistake becomes a check or test before it becomes a line in a skill.

## Autonomy

Proceed without asking on anything that can be undone: branches, edits, local runs, draft PRs. Pause for irreversible steps: deploys, data deletion, force pushes to shared branches, messages to people outside the project. Requirements and owner decisions are never yours to change, whatever the autonomy level.

"No" is a valid answer. When asked whether to add something, give your real judgment, including "this does not earn its place".

## Subagents

Start every subagent prompt with the contract in `create-agent-team` section 5, then the goal, inputs as paths, allowed actions, output format and stop condition. Run them in the background, give file pointers instead of pasted context, and use the cheapest model that passes the checks for exploration and mechanical work. You own every subagent's result: read the diff and rerun its evidence before you report it.

## Writing the reply

Lead with what changed for the user. Short declarative sentences. Give each claim its evidence or label. Name the skill and part you followed.

## Ending a session

1. Append the inbox entry the routed skill asks for to `.claude/learnings/INBOX.md`.
2. Rewrite `HANDOFF.md`: done, in progress, next step, open questions, commands to run first.
3. Offer a quick `reflect` in one line. Run it only if the user says yes or asked for it.

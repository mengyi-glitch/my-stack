---
name: "reflect"
description: "Use when the user says reflect, asks what is worth changing in their AI workflow, or wants a quick pass at the end of a session: reviews logged lessons, researches current practice, and returns a ranked change list."
---

# Reflect

Find what is worth changing, with evidence, and let the user decide. Change nothing yourself.

"Quick reflect" or a session-end pass: do part A, then report. "Reflect": do A, B and C.

## A. What our own evidence says

1. Read `.claude/learnings/INBOX.md`, the scoreboard and `GUARDS.md` if they exist. Add an inbox entry for each correction, failed gate or proven finding from this session that is not logged yet.
2. Merge duplicates. `seen` counts distinct task IDs, not retellings. Keep an entry only if it would change what a future agent does and will still hold in six months.
3. For each entry seen in two tasks, pick ONE fix. Once is enough when the mistake cost marks, money or data, or overrode an owner decision. Take the first fix that works: change the code so the mistake cannot be written; the cheapest reliable check or test, with an error that says what to do instead; one line of text in a skill, prompt or role, for a judgment call only. A new check or rule must be shown failing on the old mistake and passing on a known-good case it could inconvenience.
4. Tally which part of the brief was missing behind each user correction: goal, done check, proof, known facts, constraints, or none.
5. List what has not earned its place: skills, roles, rules or checks with no proven use since the last reflect.
6. Mark an entry as a candidate for the shared library only if it names no path, service, product term or credential of this project. Rewrite it as the general class of mistake and leave the project detail behind. The full gate is in `references/promotion-gate.md`.
7. Damping check. Count repeat corrections: the user corrected something already in the inbox, after its guard was live. Count reversals: a rule, skill line or check that was added and then removed or rewritten within a month. A trial removed on its measured result, or an attempt reverted as the rules require, does not count. Repeats without reversals mean the loop is too slow, so act on the oldest repeated entry now. Reversals mean it overreacts, so propose no new text rule this round and require three sightings in that area. Turn one knob at a time. The knobs and their starting values are in `references/damping.md`.

## B. What others are doing

1. Read the sources in `WATCHLIST.md` if it exists. Otherwise read the current pstack release notes, Anthropic's engineering posts, the Claude Code docs, and any source the user names. Read the pages, not search snippets. If you cannot browse, say so, list what should be read, and go to part C with part A only.
2. For each practice that differs from ours, write a card: the claim; the evidence, graded as measured, self-reported or opinion; which of our numbers or gaps it should move; what it would replace.
3. Skip ideas on the "considered, not adopted" list unless new evidence has appeared.

## C. Rank and report

One list of at most ten items, strongest first, across every level: architecture, overall approach, roles, skills, prompts, checks. For each item give:

- The level, and the change in one sentence
- The evidence and its grade. Our own data outranks outside claims. Measured outranks opinion
- The expected benefit: which number should move
- The cost and the risk, including context added
- How to trial it on the golden set, and what it replaces or removes
- Whether it can be undone

Then give the brief tally, the two damping counts and the prune list. Say "no change" if nothing clears the bar. No change is a valid result.

## Rules

- Propose only. The user approves each item.
- Adopt an item only after a trial on the same start commits and model as the baseline, where no golden task that passed now fails and the target improves. Report which tasks changed outcome, not only a total. One change per trial. Without such a trial, call it a reversible pilot.
- Never propose a change to `REQUIREMENTS.md`. Only the user amends it.
- Record rejected ideas with the reason, so they are not proposed again.

# Stuck brief (read-only diagnosis)

Run this in a fresh context that has not seen the failed attempts. Fill each `<...>` from the repository first; ask the user only for what the code cannot show.

```text
You are reviewing <what> (<stack>). Analysis only. Do not modify anything.

INPUTS
- OUR CODE: <repository, branch, commit>. Files that matter: <paths>
- REFERENCE that works: <project or example>. Files that matter: <paths>

PROBLEM
<What happens and what should happen, with numbers: readings, rates, thresholds, how often it fails.>

FIXED CONSTRAINTS
- <What cannot change>
- Pass rule: <numbers>
- Deliberate decisions, not bugs: <owner decisions this touches>
- Keep it general. Do not tune to one sample.

TASKS
1. For each technique or setting in the reference, say whether it applies to ours and why, with file:line in both.
2. List every gate in our pipeline in order. Name the first one this problem fails.
3. Recommend one fix, in order, with the code points to change and what to measure to confirm it.
4. Say what the reference's tests prove and what they do not.

RULES
- Cite file:line for every claim. Mark anything not read as (inferred). Write NOT FOUND when something is absent.
- Use only numbers given here or found in the code.
```

## Why each part is there

| Part | Prevents |
| --- | --- |
| INPUTS with exact commit and files | Reading the wrong code, or skipping the reference |
| PROBLEM with numbers | Guessing. With numbers, a fault is often found by arithmetic |
| FIXED CONSTRAINTS | "Fixing" deliberate choices, and overfitting to one sample |
| TASKS 1 and 4 | Copying the reference blindly, or ignoring it |
| RULES | Invented facts, and edits before a diagnosis |

## The plan prompt (second fresh context)

```text
Turn this diagnosis into a plan another agent can execute.
Give: the start commit, the pass rule, a baseline to measure before any edit,
then one stage per step with its edit points. Change a later stage only if the
measurement shows it is the next failure. Keep unrelated subsystems out of the
patch. State what to deliver, what stays out, and what remains unverified.
```

Then implement one stage in a third fresh context that sees the plan, not the failed history. Measure before starting the next stage.

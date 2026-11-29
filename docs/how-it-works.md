# How it works: a closed control loop

```text
 Reference ──> Error ──> Controller ──> Model + repo ──> Output
 (locked        (what     (brief, skills,  (writes and      (diff and
  "done")       checks     rules, hooks,    runs code)       evidence)
     ^          showed)    prompts)                             │
     │             ^                                            v
     │             └────────────── Sensors <────────────────────┘
     │                    (gates, real runs, reviewers)
  only the owner changes it
```

The reference says what done means. Sensors measure the real output. Only the gap between them, the error, drives a correction. Most setups tune the controller and starve the sensor; a loop is never better than its sensor.

| Loop | Speed | Error signal | Corrects | Skill |
| --- | --- | --- | --- | --- |
| Inner | Minutes | A check fails | The output | create-agent-team |
| Middle | Days | The same mistake twice in a project | That project's checks, skills, prompts | reflect |
| Outer | Weeks | The same lesson in two projects | This library | reflect + promotion gate |
| Approach | Monthly | Numbers stop improving; outside practice | The approach itself | reflect (full) |

## Six rules

1. Lock what "done" means before code exists. Every task gets a check that can fail.
2. One writer, separate judges. Judges start with a clean context.
3. Evidence or it did not happen: every "done" and every finding carries a command and its output.
4. Machines check first, models second, the owner last.
5. Fix repeated mistakes in code before text. A skill line is the last resort.
6. Grow slowly. Add a skill only when the same failure shows up twice.

## Where guidance lives (highest row that works)

| Guidance | Put it in | Context cost |
| --- | --- | --- |
| Must hold every time | Hook, lint, type, test, CI | None until it fails |
| Needed almost every session | CLAUDE.md, one screen | Every turn |
| A procedure for some tasks | A skill | One line until used |
| Detail for a skill | A reference file in the skill folder | None until read |
| Facts about one code area | `.claude/rules/<area>.md` with `paths` | Only when those files are touched |
| Advice for one task | The brief | That task |

Skills are split by job (brief, set up, build, reflect, stay lean). Facts about code areas live inside each project, not in this library.

## Runbook

| Step | Who | What |
| --- | --- | --- |
| 1 | Owner | Rough ask, or attach documents |
| 2 | clarify-requirements | Brief or quoted requirements. Owner confirms |
| 3 | Owner | "Create an agent team" |
| 4 | Lead | Picks roles, writes prompts |
| 5 to 9 | Explorers, Implementer, gates, Reviewer, Lead | Build, check, break, rerun findings |
| 10 | CI, Auditor | Acceptance script on the merge commit every task; Auditor at milestones |
| 11 | Lead | Report with evidence and dismissed list; inbox entry |
| 12 | Owner | Merge decision |
| 13 to 15 | reflect, Owner | Proposed fixes; owner approves; promotion to this library |

## What to track

First-pass acceptance (accepted at first hand-over ÷ all tasks started) and escapes (defects ÷ merged tasks re-checked at random), plus corrections and cost per accepted task. Exact definitions are in [damping](../skills/reflect/references/damping.md). Start with a baseline of ten tasks and no tuning, then freeze them as regression cases in the project's `golden/`.

# Damping: how hard the loop reacts

Target: the fastest correction that does not overshoot. Each lesson is corrected at most twice, and no rule is taken back.

| | Underdamped: overreacts | Overdamped: lags |
| --- | --- | --- |
| Looks like | Large rewrites after one failure. Rules added, then removed | The same correction a third time. Inbox entries that sit for weeks. A question before every step |
| Cause | A big change made on one data point | More proof demanded than the risk needs |

## Knobs

| Loop | Knob | Starting value |
| --- | --- | --- |
| Task | Size of one attempt | One cause per change, inside the files the brief names |
| Task | Attempts before a reset | Two failed attempts on one fault, then revert and re-brief. Three rounds at most |
| Project | Sightings before a rule | Two. One when the mistake cost marks, money or data, or overrode an owner decision |
| Project | Size of one fix | One change per lesson, and a check before text |
| Library | Proof before promotion | Two projects, or three sightings in one when it cost marks, money or data. The receiving project shows the same failure and its good work still passes |
| Library | Rollout and rollback | One project first for ten tasks, then the rest. Roll back by moving the version pin |
| Approach | Changes per reflect | One trial at a time, adopted only if the golden set does not drop |
| All | Removal | A rule goes only after two months unused. Adding is quicker than removing |

## Counters

| Counter | Counts | If it rises |
| --- | --- | --- |
| Repeat corrections | The user corrects something already in the inbox, after its guard was live | The loop lags. Act on that entry now; one sighting is enough for that kind of mistake |
| Reversals | A rule, skill line or check added, then removed or rewritten within a month. A trial removed on its measured result, or an attempt reverted as the rules require, does not count | The loop overreacts. No new text rule this round; require three sightings in that area |

Turn one knob at a time. Wait ten tasks before judging, because one task in ten is noise. The values are judgment, not measurements; the counters are the practical test.

## Where a lesson goes (first yes wins)

1. Can the codebase make the mistake impossible?
2. Can a check or test catch it, with an error that says what to do instead? Pick the cheapest reliable one.
3. Only then: one line of text in a skill, prompt or role, for a judgment call.

A new check must be shown failing on the old mistake and passing on known-good work.

## Scoreboard (per ten tasks)

Every task gets an ID when it starts; retries keep it.

- First-pass acceptance (headline): tasks accepted at the first hand-over with no correction ÷ all tasks started. Abandoned or re-briefed tasks count as not accepted.
- Escapes: merged tasks with a defect found later ÷ merged tasks re-checked, picked at random. Show how many were re-checked. Zero escapes in ten re-checks only shows the rate is probably under about 26%.
- Corrections per task, cost per accepted task (failed attempts included), and owner minutes per accepted task if the owner logs them.

# Task brief layout

Most important line first. Every requirement has a check that can fail.

```markdown
Goal: <one sentence: what is wrong or what is wanted>

Done when:
- R1 <what must be true>. Check: <command or measurement> → <expected result>. Must reject: <plausible wrong result>. Must accept: <valid variation, if high-stakes>
- R2 ...
- End to end: <one check of the goal itself> → <expected result>
- Standing: <items from STANDING.md that apply>

Proof to show: <the real output to return, e.g. the command and its raw output>

Known facts: <symptoms, repro steps, logs, a working reference to learn from>
- guess: <the user's theory of the cause, labelled as a guess>

Constraints: <limits the code cannot reveal>
- Deliberate, do not change: <OD IDs and Not wanted items this task touches>
- Out of scope: <...>

Assumed: <each ASSUMED reading>
ADDED: <at most one check the user did not ask for>
Questions: <at most three, each with a default answer>
```

Leave out: the method, a step list, anything the agent can read in the repo, and generic advice such as "write clean code".

Weak: "The export is broken, please fix it and keep the code clean." Nothing can fail and "clean" cannot be measured.
Strong: "The csv export drops its last row. Done when the 60k-row fixture exports every row. Show the row counts before and after."

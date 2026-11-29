# Requirement files: layouts

## REQUIREMENTS.md (project, locked)

Quote the source word for word. One requirement per row. Every row has a check run the way the evaluator runs it.

```markdown
# Requirements (version 1, locked YYYY-MM-DD, approved by <owner>)

## Evaluator
- Who: <marker, client, reviewer>, on <machine: e.g. a clean machine with only Docker>.
- Will do: <exactly what they type or click>.
- Will not do: <install tools, run scripts, edit files, read the README...>.

| ID | Requirement, quoted from the source (file, section) | Check |
| --- | --- | --- |
| R1 | "<exact words>" (brief.pdf, p2) | Fresh clone, then `<the one command>`. No other command. |
| R2 | "<exact words>" | `<command>` → <expected result>. Rejects: <near-miss>. Accepts: <valid variation> |

## Change log
- vN YYYY-MM-DD: R2 changed from "<old>" to "<new>". Owner's words: "<quote>".
```

Lock it in three layers: a deny rule for the path in `.claude/settings.json`; a line in `acceptance/run.sh` that fails when the file differs from the approved tag, with the tag protected on the host; CODEOWNERS plus branch protection on the host. Only the check that runs outside the agent's reach counts.

## STANDING.md (standing personal requirements)

```markdown
# Standing requirements
- Every time: <the user's words>. (<owner>, YYYY-MM-DD)

## Not wanted
- <output or kind of output>: <the user's reason, in their words>. (<owner>, YYYY-MM-DD)
```

An agent adds a row only when the user says "every time" or "always", or rejects an output.

## docs/DECISIONS.md, Owner decisions section

```markdown
## Owner decisions
- OD1: <approach, model, architecture, interface, data source or way of judging results>. "<the user's words>" (<owner>, YYYY-MM-DD)
```

Owned by the user even when unwritten: the approach or model named in the goal, the architecture and outside interfaces, which data is used and how results are judged, and scope.

## Three lifetimes

| Kind | Lives in | Lifetime | Checked by |
| --- | --- | --- | --- |
| Project | `REQUIREMENTS.md`, locked | Whole project | Acceptance script every task (not-yet-due rows pending); Auditor at milestones and hand-ins |
| Standing | `STANDING.md` | Until the user removes it | Reviewer, every task |
| Task (default) | The task brief | Until the user accepts the task | Reviewer, that task |

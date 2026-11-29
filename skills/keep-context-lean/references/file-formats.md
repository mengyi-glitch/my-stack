# File formats

## docs/MAP.md (about 60 lines, pointers only)

```markdown
# Map
| Path | Owns | Entry | Tests |
| --- | --- | --- | --- |
| src/api/ | HTTP handlers and auth | src/api/server.ts | tests/api/ |
```

Large project: one map of areas, plus `docs/map/<area>.md` read only when that area is touched. Every path must exist; CI fails when one does not.

## docs/DECISIONS.md (append-only)

```markdown
## Owner decisions
- OD1: <decision>. "<owner's words>" (<owner>, YYYY-MM-DD)

## Design decisions
- YYYY-MM-DD · <decision> · because <reason> · replaces <what>
```

## HANDOFF.md (under 30 lines, rewritten each session)

```markdown
# Handoff (YYYY-MM-DD)
Done: ...
In progress: ...
Next step: ...
Open questions: ...
Run first: `<commands>`
```

## docs/MITIGATIONS.md

```markdown
## <cause: rework | rediscovery | always-on context | long session | noisy output | oversized reads | team overhead>
Signal: <how to recognise it>
Mitigation: <what was changed>
Before → after: <tokens or turns, files read, lines of output, over N tasks>
Status: trial | worked | failed
```

Keep failed entries so they are not retried.

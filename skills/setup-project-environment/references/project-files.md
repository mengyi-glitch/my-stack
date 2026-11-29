# Starting contents for project files

Keep each file short. Formats for REQUIREMENTS.md, STANDING.md and owner decisions are in the clarify-requirements skill's `references/requirements-file.md`.

## CLAUDE.md (20 lines at most)

```markdown
# <project>
Commands: check `scripts/check.sh` · test `<cmd>` · run `<cmd>`
Start by reading docs/MAP.md and HANDOFF.md. Read other files only when the task needs them.
Show the command and its output before saying done.
When corrected, or when a check catches a mistake, append a tagged lesson to .claude/learnings/INBOX.md.
For a bug, state the cause and its evidence before editing. One cause per change. After two failed attempts, stop, return to the last passing commit and apply clarify-requirements part D.
Never change or bypass an owner decision in docs/DECISIONS.md. If evidence favours another approach, keep the chosen one working, show the evidence you have and ask.
Never produce or offer anything listed under Not wanted in STANDING.md. Deliver what was asked, and offer an extra in one line.
Never edit REQUIREMENTS.md or acceptance/.
```

## .claude/learnings/INBOX.md

```markdown
# Lessons inbox
<!-- One entry per lesson. Default scope is project. reflect merges duplicates; seen counts distinct task IDs. -->
## YYYY-MM-DD · task: <ID> · scope: project · skill: <skill or none> · seen: 1
<What went wrong, in one or two lines. What would have prevented it.>
Evidence: <task, failed gate, correction>.
```

Scopes: `project` (default), `global-candidate` (names no path, service, product term or credential of this project).

## .claude/roles.md

```markdown
# Project roles
<!-- Add a row only when one kind of mistake escaped every current role twice. Remove a role with no proven catch. -->
| Role | Sees | May do | Must return | Stops when | Use when |
| --- | --- | --- | --- | --- | --- |
```

## .claude/settings.json

Enables the shared plugin for everyone who opens the project, and blocks agent edits to the locked files. Check the current Claude Code docs for the exact permission syntax.

```json
{
  "extraKnownMarketplaces": {
    "mystack": { "source": { "source": "github", "repo": "<owner>/my-stack" } }
  },
  "enabledPlugins": { "mystack@mystack": true },
  "permissions": {
    "deny": ["Edit(REQUIREMENTS.md)", "Edit(acceptance/**)", "Write(REQUIREMENTS.md)", "Write(acceptance/**)"]
  }
}
```

The deny rule alone is not enough, because shell commands can still write files. The acceptance script's tag check and CODEOWNERS are the locks that count.

## Other files

- `docs/DECISIONS.md`: an "Owner decisions" heading, then append-only design decisions, one line each.
- `STANDING.md`: a "Not wanted" heading.
- `docs/MAP.md`, `HANDOFF.md`, `docs/MITIGATIONS.md`: see the keep-context-lean skill, when the project grows.

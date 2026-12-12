# my-stack

A small Claude Code plugin for getting trustworthy, low-slop AI code with little human review. Install it once in any project and its skills load on demand, when a matching problem comes up.

It treats AI work as a closed control loop: a locked definition of "done" is the reference, project checks are the sensors, and only measured error changes the skills. See [docs/how-it-works.md](docs/how-it-works.md).

## Main reference: pstack

This library is built on the methods of **[pstack](https://github.com/cursor/plugins/tree/main/pstack) by Lauren Tan ([poteto](https://github.com/poteto))**, MIT licensed: evidence-first flow, per-task roles, proof-based review, and lessons turned into checks rather than text. No pstack files are copied here. Its ideas were read, adapted and combined with research on agent teams, slop review, briefing and skill libraries. Any mistakes in the adaptation are ours.

pstack itself can be installed alongside, from its upstream repository, through this marketplace (see below). Its skills are manual-only in Claude Code, so it adds little always-on context.

## Skills

| Skill | Say or do | It does |
| --- | --- | --- |
| `banana-mode` | `/mystack:banana-mode` | Entry point. Restates the goal, then routes the request to the skill and part below that fits, with the rules that hold across all of them. Manual only |
| `clarify-requirements` | A rough ask, an attached brief or rubric, "requirements changed", "I'm stuck" | Writes a measurable brief, extracts quoted requirements, or drafts a read-only diagnosis brief |
| `setup-project-environment` | "Set up the project environment" | Adds gates, a done-blocking hook, CI, locked requirements with an evaluator-copy acceptance check, a verify skill and the lesson inbox |
| `create-agent-team` | "Create an agent team" | Picks the smallest team, writes each prompt, isolates the judges, reruns findings, records the outcome |
| `reflect` | "Reflect" or "quick reflect" | Turns logged lessons into ranked, evidence-backed proposals. Changes nothing itself |
| `keep-context-lean` | Token cost climbing, or one task far over budget | Measures, diagnoses one cause, tries and records a mitigation |

Five skills, one job each, short descriptions, plus `banana-mode`, a manual-only router that adds no always-on context. Detail sits in each skill's `references/` folder and is read only when a step needs it. In Claude Code, plugin skills are namespaced, for example `/mystack:reflect`.

## Install in a project

Push this repository to GitHub, then pick one way.

**For everyone who opens the project (recommended).** Commit this as `.claude/settings.json` in the project (also in [examples/project-settings.json](examples/project-settings.json)):

```json
{
  "extraKnownMarketplaces": {
    "mystack": { "source": { "source": "github", "repo": "<owner>/my-stack" } }
  },
  "enabledPlugins": {
    "mystack@mystack": true,
    "pstack@mystack": true
  }
}
```

Drop the `pstack@mystack` line to leave pstack out. The pstack pin is a commit, because upstream has no tags; a weekly workflow (`update-pstack`) opens a PR when a newer one exists, and the version shows in that PR. Claude Code offers to install the enabled plugins when the folder is trusted. To pin a release, add `"ref": "v0.1.0"` to the source.

**From the Claude Code prompt.**

```text
/plugin marketplace add <owner>/my-stack
/plugin install mystack@mystack
/plugin install pstack@mystack        # optional
```

Add `--scope project` to the CLI form (`claude plugin install mystack@mystack --scope project`) to record it in the project's settings.

**While developing this library.** `claude --plugin-dir /path/to/my-stack`, then `/reload-plugins` after edits.

Then, in the new project, say "set up the project environment". It creates the project-only files (checks, `REQUIREMENTS.md`, `STANDING.md`, `docs/DECISIONS.md`, `.claude/learnings/INBOX.md`, a verify skill) inside that project, never here.

Not yet verified: whether a plugin enabled in project settings loads in Claude cloud sessions without an interactive install. Test it once.

## Layout

```text
my-stack/
├── .claude-plugin/
│   ├── plugin.json            this repository is the plugin
│   └── marketplace.json       lists mystack (./) and pstack (upstream, pinned commit)
├── skills/
│   ├── banana-mode/           entry router to the five skills below (manual only)
│   ├── clarify-requirements/  references: task-brief, stuck-brief, requirements-file
│   ├── setup-project-environment/  references: project-files, acceptance-run.sh, verify-app
│   ├── create-agent-team/     references: role-catalog, team-setup-prompt
│   ├── reflect/               references: damping, promotion-gate
│   └── keep-context-lean/     references: file-formats
├── docs/
│   ├── how-it-works.md        the loop, the six rules, where guidance lives, the runbook
│   └── case-studies.md        four failures and the guard each added
├── prompts/README.md          index of the paste-ready prompt templates
├── examples/                  sample project settings files
├── golden/                    invented regression fixtures (real tasks stay in each project)
├── scripts/
│   ├── lint-skills.sh         frontmatter, size budget, references exist, sanitization
│   ├── check-sanitized.sh     secrets, personal paths, emails, project denylist
│   └── update-pstack-pin.sh   moves the pstack pin to the newest upstream commit
├── .github/workflows/
│   ├── gate.yml               CI: lint, sanitization, plugin and marketplace validation
│   └── update-pstack.yml      weekly: opens a PR when upstream pstack has a newer commit
├── AGENTS.md                  shared multi-agent workflow, model routing and repo rules
├── CLAUDE.md                  Claude Code pointer to AGENTS.md and plan.md
├── .clinerules                Cline (local worker) pointer and single-file guardrails
├── plan.md                    live repo state, locked decisions, contracts and task list
├── GUARDS.md                  registry: mistake, guard, enforced by, first seen
└── CHANGELOG.md
```

## How it improves itself

1. **Capture.** When corrected, or when a check catches a mistake, the agent appends a tagged entry to the project's `.claude/learnings/INBOX.md`. Installed plugin files are a cache, so agents never edit this library in place.
2. **Reflect.** `reflect` merges duplicates, counts sightings, and routes a lesson seen in two tasks to the strongest fix: code, then the cheapest reliable check or test, and only then one line of text. It reports two damping counters (repeat corrections, reversals) so the loop neither lags nor thrashes ([damping](skills/reflect/references/damping.md)).
3. **Promote.** A lesson that names nothing project-specific, seen in two projects, comes here, after the owner reads the exact patch and PR text locally, through the [promotion and sanitization gate](skills/reflect/references/promotion-gate.md). Project-specific skills, names and data stay in their project.
4. **Owner merges.** Agents propose. Only the owner merges, and only the owner changes a project's locked requirements.

## Contributing a change

One small change per pull request, stating the mistake, the evidence, and what it removes or replaces. Run:

```bash
bash scripts/lint-skills.sh
bash scripts/check-sanitized.sh --deny /path/to/project/.claude/learnings/denylist.txt
claude plugin validate .
```

This repository is public. Never commit secrets, personal details, or client, course or product names.

## Credits

- [pstack](https://github.com/cursor/plugins/tree/main/pstack) by Lauren Tan (poteto), the main reference.
- Published guidance and research from Anthropic (Claude Code docs, engineering posts), Cognition, and studies on multi-agent failures, code review reliability and context length, as summarised in the project's research notes.

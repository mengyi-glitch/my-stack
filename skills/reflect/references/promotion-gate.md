# Promotion and sanitization gate

How a project lesson becomes part of this shared library. Promote the class of mistake, not the instance, and promote it as a check whenever possible. This library is public: nothing project-specific may reach it.

## Tiers

| Tier | Holds | Entry rule |
| --- | --- | --- |
| Core (this plugin) | Skills and checks true for every project | Proven in two projects of different kinds, or three times in one when it cost marks, money or data |
| Pack (a second plugin in this marketplace) | Skills, roles and checks for one kind of project | Proven in two projects of that kind. Create a pack only when a second such project exists |
| Project (`.claude/` in that repo) | Its verify skill, feature files, area rules, contract, roles | None. The project owns it. Never promoted directly |

A lesson lives at the lowest tier where it is true.

## The gate, cheap checks first

1. **Source.** Promotion reads only inbox entries tagged `scope: global-candidate`. It never copies project skills or files.
2. **Generalise.** Rewrite the entry as the general class of mistake. Example: "the marker runs one docker command, the agent built setup scripts" becomes "work verified on the builder's machine, not the way the evaluator runs it", routed to a check: an acceptance script that copies the evaluator from a fresh clone.
3. **Sanitize.** Draft the public rule with an invented minimal example; keep the incident evidence in the project. Write the commit message and PR text to a file, then run `scripts/check-sanitized.sh --deny <project denylist> <changed files> <that file>` from the library repo. The denylist lives in the project (`.claude/learnings/denylist.txt`: repo name, product and client names, hostnames, people), never in the library. The script also rejects emails, home-directory paths, keys and tokens. Any hit blocks the change. A pattern scan cannot see a distinctive business rule, a fact combination or quoted client wording; step 7 is the check for those.
4. **Evidence.** The lesson was seen in two projects, or three times in one when it cost marks, money or data.
5. **Size.** One small change per proposal. It states the mistake, the evidence, and what it removes or replaces. Edit an existing skill by default; a new skill must show no existing trigger covers it. `scripts/lint-skills.sh` passes.
6. **Trial.** No golden task that passed now fails, its target case improves, and a known-good case it could inconvenience still passes, judged by a fresh agent that did not write it.
7. **Owner reads, then merges.** The owner reads the exact patch, commit message and PR text locally. Nothing reaches the public remote before that yes. Only the owner merges.

Rejected candidates stay in the inbox with the reason, so they are not proposed again.

## Rollout

- Record each merged change in `CHANGELOG.md` and the guard it adds in `GUARDS.md`.
- Tag releases. Projects that need stability pin a tag in their marketplace source; active projects track the default branch.
- A change goes to one project first. Others follow after ten tasks with no drop in first-pass acceptance. Roll back by moving the pin.

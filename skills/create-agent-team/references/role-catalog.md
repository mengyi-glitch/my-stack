# Role catalog

Roles are functions, not job titles. A role is defined by five fields: objective, what it sees, what it may do, what it must return, and when it stops. The rule behind the "Sees" column: **writers share context, judges do not.**

| Role | Sees | May do | Must return | Used when |
| --- | --- | --- | --- | --- |
| Lead (orchestrator) | The brief and the requirements | Design, delegate, rerun findings, decide | The result with evidence, and what it dismissed | Always. It is the session the user talks to |
| Explorer | One question and one area of the code | Read only | An answer under 200 words with file:line references | Unfamiliar code, many files, or a working reference to compare |
| Implementer | Goal, done check, constraints, file paths, the chosen data shape | Write code. The only writer | One line per changed file, and the command output proving the done check | Any change bigger than one sentence |
| Reviewer | The done check, requirements touched, owner decisions, Not wanted list, the diff and the repository. Never the builder's messages | Read and run. Never edit | Only findings proven by a run, plus OVER-CHANGE, DECISION and at most one RISK finding | Any change that is not trivial |
| Auditor | `REQUIREMENTS.md`, `STANDING.md`, owner decisions and the repository at one commit | Run each check from a fresh clone. Never edit | PASS, FAIL or CANNOT VERIFY per requirement, PENDING for requirements not yet due, "N of M passed at <sha>" | Locked requirements, milestones, hand-ins |
| Scout (reflect only) | A watch list, the scoreboard, `GUARDS.md`, rejected ideas | Read and search. Never edit a skill | At most three idea cards with an evidence grade | A full reflect |

## Job titles mapped to functions

| Job title | Real function | Who does it |
| --- | --- | --- |
| Project manager | Hold the goal and the definition of done | The user and the locked requirements; the Lead restates them |
| Architect, tech lead | Choose the design, judge findings | Lead |
| Engineer | Write the code | Implementer |
| QA, tester | Run the real thing against the requirements | Auditor |
| Code reviewer | Try to break the change | Reviewer |
| Liaison | Carry messages between agents | Nobody. Every message goes through the Lead |

## Skip

- Peer swarms where agents message each other freely.
- A role per job title. Add a role only when it catches something the others miss.

## Growing the catalog in a project

A project adds a row to `.claude/roles.md` when one kind of mistake escapes every current role twice. Each row has the five fields and a "use when" line. Illustrations: a UI driver for a web app, a data checker for a pipeline. A role proven in two projects can be proposed for this library through the promotion gate. A role with no proven catch is removed.

# Guards registry

For people, not agents: answers "have we seen this before?" without loading anything into context. One row per class of mistake.

| Mistake (class) | Guard | Enforced by | First seen |
| --- | --- | --- | --- |
| Verified on the builder's machine, not the way the evaluator runs it | Locked `REQUIREMENTS.md` with Evaluator section; `acceptance/run.sh` from a fresh clone; Auditor | Acceptance script in CI on the merge commit, Auditor | Case 1 |
| Requirement drifts or is edited to go green | Lock tag check (tag protected on the host), deny rule, CODEOWNERS on requirements, acceptance, check scripts and CI | Acceptance script, branch protection | Case 1 |
| Many changes before the cause is known; long thread of failed edits | Cause before edit; one cause per change; thrash stop after two attempts; stuck brief in a fresh context | create-agent-team, CLAUDE.md rule, Reviewer OVER-CHANGE | Case 2 |
| Agent overrides an owner's chosen approach | Owner decisions list; keep it working, show the evidence and the cost of a comparison, ask once | Implementer rule, Reviewer DECISION, Auditor | Case 3 |
| Rejected output offered again; extras beyond the brief | "Not wanted" list; deliver only "proof to show" | CLAUDE.md rule, Reviewer DECISION | Case 4 |
| "Done" with nothing run | Evidence rule; Stop hook running `scripts/check.sh`; new test shown failing before the fix | Hook, CI, Implementer | Research |
| A check passes the wrong result, or rejects a valid one | Each check names a near-miss it must reject and, when high-stakes, a variation it must accept; owner confirms | clarify-requirements | Review |
| Client detail leaks into the public library | Invented example; scan includes commit and PR text; owner reads before the first push | Promotion gate | Review |
| Reviewer reports opinions, or approves leniently | Findings need a run; "no findings is valid"; fresh context; Lead reruns; regressions kept even outside the done check | create-agent-team | Research |

Case details: [docs/case-studies.md](docs/case-studies.md).

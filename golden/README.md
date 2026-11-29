# Golden set

Frozen regression tasks: after a change to a skill, prompt or role, no task that passed may fail, and its target case must improve.

Real tasks stay private, in each project's own `golden/`. This public folder holds only invented fixtures that run without project code (run `scripts/check-sanitized.sh` on them). One file each:

```markdown
# G01 <task type>
Brief: <the five-part brief>
Done check: <requirements with checks, plus the end-to-end check>
Start: <commit or fixture> · model: <model and version>
Baseline: <first-pass yes/no, corrections, cost> at <library version>
Seen: <yes if this case shaped a prompt edit; then it is regression only>
```

Judge a change on several runs, never one, with a fresh agent that did not write the change, and report which tasks changed outcome. Re-run the set after every model upgrade, so a model change is not credited to a skill. For promotion, add later tasks picked before their outcome is known. Keep a few known-good and known-bad diffs to re-test the Reviewer: faults caught ÷ planted, and false alarms on good diffs.

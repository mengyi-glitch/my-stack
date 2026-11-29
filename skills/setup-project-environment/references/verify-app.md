# verify-app skeleton

Write this as `.claude/skills/verify-app/SKILL.md` in the project. Use real commands and selectors from the repository. A verify skill never run end to end is a draft.

```markdown
---
name: verify-app
description: Use after any change to <app> to launch it, drive it and capture proof that the change works.
---

# Verify <app>

## Launch
<exact command>. Usable when <signal: port answers, log line, window title>.

## Doctor
<one read-only health check, e.g. `curl -fsS localhost:PORT/health`>.

## Drive
<real commands, requests or UI selectors that exercise the feature>.
Feature detail: read `features/<feature>.md` only when that feature is touched.

## Evidence
Capture <command output, screenshot, stored value read back> into <path>. Paste the raw output in the report.

## Cleanup
<stop processes, remove test data>.
```

Add one `features/<feature>.md` per feature as features appear. Update it in the same commit as the code it describes.

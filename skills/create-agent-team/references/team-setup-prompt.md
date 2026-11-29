# Team setup prompt

What the user types to start a team. The Lead writes every agent prompt from the skill; the user writes only this.

```text
Create an agent team for this task.

Goal: <one sentence>
Done when: <each requirement with its check, and one end-to-end check>
Proof to show: <the output you want back>
Known facts: <symptoms, logs, the working reference if any; label guesses>
Constraints: <limits; owner decisions and Not wanted items this touches; out of scope>
```

If the brief is rough, run clarify-requirements first and paste its output here.

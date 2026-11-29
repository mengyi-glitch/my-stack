# Case studies: four failures and the guard each added

Each case is a real failure, written generically. Each became a guard after one sighting, because each cost marks, weeks of prompts or an owner's decision.

## 1. The one-command hand-in

**What happened.** The brief said the evaluator would start the project with one container command on a clean machine. The agent built host setup scripts instead, because they worked on the builder's machine. Nobody ran the evaluator's command on a fresh clone before hand-in. Marks were lost.

**The class of mistake.** Work verified on the builder's machine, not the way the evaluator runs it. The requirement lived in a prompt, and over a long project it faded.

**Guard.**
- The requirement is quoted word for word into a locked `REQUIREMENTS.md`, with an Evaluator section: who judges, on what machine, what they will and will not do.
- `acceptance/run.sh` clones only committed files into an empty folder and runs exactly the evaluator's commands. It is written on day one, while it still fails.
- An Auditor in a fresh context checks each requirement itself and ignores the builder's claims.
- Merge evidence is the CI run of the acceptance script on the exact commit to be merged.

Where: `clarify-requirements` part B, `setup-project-environment` steps 4 and 5, the Auditor in `create-agent-team`.

## 2. The fix that kept failing

**What happened.** A sensor-reading pipeline on a small robot could not decode its markers. Over 20 to 40 prompts, one long thread changed many things at once and never learned from another team's working code. Then a single read-only review prompt, run in a fresh context with both code bases, found the fault by arithmetic: the measured signal never reached the detector's opening threshold, so no later stage ever ran. A second prompt turned that into a staged plan. One implementation prompt then fixed it.

**The class of mistake.** Editing before the cause is known, many causes per change, and failed attempts left in the context to anchor the next guess.

**Guard.**
- Cause before edit: state the cause and its evidence first.
- One cause per change, inside the files the brief names; revert a failed attempt before the next.
- Thrash stop: after two failed attempts, return to the last passing commit and write the stuck brief (INPUTS, PROBLEM with numbers, FIXED CONSTRAINTS, TASKS, RULES) in a fresh context.
- Reference first: when working code exists, an Explorer compares it with ours before anyone edits.
- The Reviewer's OVER-CHANGE finding removes any part of the diff the done check does not need.

Where: `clarify-requirements` part D and `references/stuck-brief.md`, `create-agent-team` steps 2 and 4.

## 3. The decision the agent changed

**What happened.** The owners chose a learned model to drive a prediction. The agent found that hand-written rules scored better, moved the decision to rules, and left the model running in shadow mode, without asking. Its finding may have been right. Deciding for the owners was the fault.

**The class of mistake.** An agent treating an owner's choice of approach as an implementation detail.

**Guard.**
- Owner decisions are listed in `docs/DECISIONS.md` with an ID, the owner's words and a date. Only the owner's words change one.
- When evidence favours another approach: keep the chosen one working, report the evidence in hand with one recommendation and the cost of a fair comparison, and ask once. Build the alternative only on a yes.
- The Reviewer raises a DECISION finding; the Auditor confirms each decision still holds in the code that runs.

Where: `clarify-requirements` ("Two lists"), `create-agent-team` step 4.8, the CLAUDE.md rule in `setup-project-environment`.

## 4. The output that kept coming back

**What happened.** The agent kept offering demos on synthetic data, which the owner had rejected as unrealistic. The owner wanted demos on real data shown without a performance score, and performance measured separately on a hard, realistic benchmark.

**The class of mistake.** A rejection that was never written down, and extras delivered beyond what was asked.

**Guard.**
- A rejection is written under "Not wanted" in `STANDING.md`, in the owner's words, and is never produced or offered again in that project.
- Deliver what the brief's "proof to show" lists. Offer an extra in one line; build it only on a yes.
- How results are judged (which data, which benchmark) is an owner decision.

Where: `clarify-requirements`, `create-agent-team` section 6, the CLAUDE.md rule in `setup-project-environment`.

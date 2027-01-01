---
name: stage-delivery
description: Runs a planned stage from context/plans/ step by step, from moving it into context/current/ to archiving it. Use only when the owner starts, resumes or continues a planned stage or its next step ("start the next stage", "continue the stage", "next step", "close the step"). Not for ideas (idea-capture), turning an idea into a plan (grill-me), small fixes, or questions.
user-invocable: false
---

# Stage delivery

Every stage travels **plan → current → archive**, one step at a time. A plan arrives already split into numbered steps (written by the `grill-me` skill or dropped in by the owner); this skill builds it. Who commits and pushes, and how branches work, is in `.claude/rules/general.md`.

## Where to start

1. **Something in `context/current/`?** Resume it; if several stages are there, ask which one. Read the plan, `stage-1-discovery.md` and every `step-NN/` note, then tell the owner in a few sentences where the stage stands and what the next step is. Never assume a step is closed without a note saying the owner confirmed it. When the owner has just asked for the next step, that is the go-ahead.
2. **Nothing there?** Summarise what waits in `context/plans/` and recommend the next plan with one sentence of reasoning; the owner decides.
3. **Only an idea, or a plan without steps?** Do not plan here: say so in one line and hand over to `grill-me`.

## Starting a stage

- **Check it is buildable**: the plan states the full behaviour (flows, edge and failure cases) and numbered steps, each a small slice the owner can test by hand. If something is missing, name it and settle it with the owner one question at a time before starting.
- **Check the branch**, as `.claude/rules/general.md` says: a stage is built on its own branch, never on `main`.
- Create `context/current/<stage-slug>/`, move the plan file there, and write `stage-1-discovery.md`: when it started, what runs alongside, anything learned while checking the plan. Later design changes are appended to it as **dated revisions**, never rewritten over.
- Add a progress record (rules: `.claude/rules/progress-log.md`).

## Step loop

1. **Implement.** Brief the `developer` sub-agent with the step: what to build, where, the decisions that apply, and what the explorer found (ask `codebase-explorer` first when the step needs the code mapped). When the developer stops on a question, bring it to the owner and **resume the same developer** with the answer. Check its result yourself before handing over; run what you can (for example a request to a route that needs no sign-in). A step that adds or changes an endpoint gets **ready-made requests** (one per scenario, with the expected answer) in its `step-NN/` folder, in a form the owner can run. Write automated tests where the plan asks for them.
2. **Owner tests.** Hand over with what to run and what to check (the ready-made requests, the records in the database, the app on a device or in the browser). Stop until the owner confirms. If it fails, diagnose (explorer), fix (developer), hand over again.
3. **Owner's manual review.** Answer the owner's questions about the code; have the developer apply what they ask.
4. **Code review**: run the `code-review` skill.
5. **Docs verdict** (below): state it with its reason in one line. If **run**, start `documentation-updater`: say it is stage work, which step shipped, what is current now and what is still unbuilt, and which code names changed; relay its summary in a sentence.
6. **Close the step.** Write `step-NN/stage-2-implementation-step-NN.md`: what was built, the testing and the owner's confirmation date, the review outcome with each decision, the docs verdict and why, and **anything the plan did not anticipate**. Add a progress record. Report the step closed, commit it or leave it ready to commit as `.claude/rules/general.md` says, then wait for the go-ahead.

Design changes mid-stage (a dropped endpoint, a changed rule) are allowed: record a dated revision in `stage-1-discovery.md` and re-cut the remaining steps. If the change touches something already shipped and documented, run the `documentation-updater` right away.

## Docs verdict

At the close of **every step and every stage**, decide on your own, without asking, whether the `documentation-updater` runs. It **runs** when the work:
- changed the **backend contract**: an endpoint added, changed or removed, a request or response shape, a status or error code, a header, or a flow a client must follow;
- changed **how the app behaves**, server or client, in a way the scenarios describe (a rule, an edge case, what the user sees or can do);
- **moved, renamed or deleted** something the docs reference (a file, folder, module, a method named in an implementation map, a link target), even if nothing else changed.

It **does not run** for scaffolding, dependency or toolchain work, lint, format or cosmetic changes, internal refactors with no behaviour change, or edits inside `context/`. A skipped step is caught by the stage-level verdict, which looks at the whole stage.

## Finishing the stage

When the last step is closed and the owner confirms the stage is complete: run the **security check** of the whole project described in `.claude/rules/security.md`, have what is serious fixed through the `developer`, and tell the owner the result in the chosen communication style; give the **stage-level docs verdict** over every step note (run the updater once if any step deferred a docs change or the stage as a whole changed what the docs describe); append the stage's **close record** to `context/progress.md` (what was built, the security check's result, the docs verdict with its reason, the open follow-ups); then move the folder from `context/current/` to `context/archive/<area>/` (the part of the project, by its folder name under `apps/`). Merging the branch into `main` waits for the owner's clear word.

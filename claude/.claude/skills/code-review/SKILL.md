---
name: code-review
description: Reviews the uncommitted app code and applies the important fixes. Use when the owner asks to review the changes, at the code-review point of a stage step, and after a small fix before reporting it ready. Not for reviewing docs, plans or configuration.
user-invocable: false
---

# Code review

1. **Start both reviewers in parallel**, in one message: `style-reviewer` (each changed file on its own) and `logic-reviewer` (the change as a whole). Both cover the uncommitted app code under `apps/`; name a narrower set of files only when the owner asked for one. If no app code is uncommitted, say so in one line and stop.
2. **Merge** their reports into one list and drop duplicates (the same line and problem from both: keep the higher severity).
3. **Decide on your own**, without walking the owner through the list:
   - **critical** and **high**: apply, unless a finding is wrong on a closer look (read the lines yourself) or conflicts with an owner's decision; then skip it and note why.
   - **medium** and **low**: skip, unless one is a one-line fix that clearly helps.
4. **Apply** the chosen findings through the `developer` sub-agent: one brief with the list, each with its file, line and fix. The hooks rerun the checks when it finishes. The reviewers are **not** run again.
5. **Tell the owner in one short message**, in the chosen communication style: how many findings there were, how many were fixed and skipped, and what each group was about (e.g. "fixed a crash on an empty list and two duplicated helpers; skipped a few naming nits"). Details only when the owner asks.
6. **Record**: in a stage step, the full list with each decision and its reason goes into the step note. For a fix outside a stage, the summary in the conversation is enough.

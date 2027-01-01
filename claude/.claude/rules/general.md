# General rules

Rules for every session in this repository.

## Commits

{{COMMITS: who commits and who pushes, from the answers in the Git step. Keep the lines that apply, drop the others.}}

- **The owner commits:** leave changes uncommitted and report what is ready to commit. Commit only when the owner asks for it.
- **The agent commits:** commit after each finished piece, once the owner confirms that it works.
- **The owner pushes:** never push; pushing is denied in the project settings.
- **The agent pushes:** push the feature's branch after committing.

## Branches

- **Nothing reaches `main` by accident.** Every feature is built and tested on its own branch. Merge it into `main` only after the owner clearly says so; never push straight to `main`.
- **Before a feature starts, check where you are**; do not create a branch blindly:
  - already on the feature's own branch or in its own worktree: carry on there. If the worktree has no branch yet, suggest a name and create it;
  - on `main`: suggest a new branch, either here or in a separate worktree.
- A feature that does not work out is dropped with its branch, once the owner agrees; `main` stays untouched.

## Which way a task goes

- **A small fix** or targeted improvement to something that already works needs no plan file and no stage folder: follow the code rules for the files touched, make the change (through the `developer` sub-agent), run the `code-review` skill and report the change as ready; who commits it is in "Commits" above. If the fix grows past a couple of files, suggest turning it into a planned stage instead.
- **An idea for later** goes to the `idea-capture` skill; **planning an idea** to `grill-me`; **building a planned stage** to `stage-delivery`.
- **Questions** about the code or the project are answered directly (with `codebase-explorer`), with no pipeline.

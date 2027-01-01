# Progress log

`context/progress.md` is the global progress log of the whole project (every part of it): what was done, what was decided, what is in progress and what comes next, so the owner sees at a glance where things stand when coming back.

- **Format: a plain numbered list of records, newest last.** No sections, no headings, no "done / planned" blocks, just records 1, 2, 3, … Each record is a short paragraph; a stage close may add a few indented lines.
- **Every record starts with its date and time**, bold, as `**YYYY-MM-DD HH:MM TZ**` (e.g. `**2030-01-31 17:32 CET**`), taken from the machine's clock (`date '+%Y-%m-%d %H:%M %Z'`) at the moment of writing, never guessed or copied from another record. A record without a timestamp is a defect.
- **What gets a record:** a stage or step closed, a stage started, a plan drafted, renumbered or dropped, a decision that changes the order of work, an idea moved into a plan or newly noted, and a small fix made outside any stage. A **stage close record** says in a few lines what was built, the docs verdict with its reason, and the open follow-ups; the detail stays in the stage folder.
- Records are only **appended**; an earlier record is never rewritten (a correction is a new record).
- **Trimming happens only when the owner asks.** Then: (1) copy the whole file, unchanged, to `context/archive/progress/progress-YYYY-MM-DD-HHMM.md` (the trim's date and time); (2) rewrite `context/progress.md` with the same header and a fresh numbered list that starts with a record of the trim (linking the archived copy), then one record each for the last finished work, the work in progress, the next steps in order, and the still-open follow-ups carried over. New records accumulate from there until the next trim.
- Earlier logs, verbatim: `context/archive/progress/` (one file per trim).

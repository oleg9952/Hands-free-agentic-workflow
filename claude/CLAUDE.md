# CLAUDE.md — repository

{{PROJECT: the product's name and two or three sentences: what it is, who it is for, which parts it has and how they connect.}} Product description: `docs/description.md`.

General rules for every session are in `.claude/rules/` (loaded at start); each app's code rules load when its files are touched.

## Security

Always on, without being asked; the details are in `.claude/rules/security.md`.

- Secrets (keys, passwords, tokens) live only in environment files: never in the code, the docs, the plans or the conversation.
- Environment files stay out of Git; only a sample file with the names and no values goes in. The user puts the real values in by hand.
- A user reaches only their own data, and everything that comes from outside is checked.

## Repository map

| Path | What it holds |
|---|---|
| `apps/server/` | {{SERVER: the backend and its stack}}; scripts and module map in its own `CLAUDE.md`. |
| `apps/mobile/` | {{MOBILE: the mobile app, its stack and platforms}}; commands and folder map in its own `CLAUDE.md`. |
| `apps/web/` | {{WEB: the website or web app and its stack}}; commands and folder map in its own `CLAUDE.md`. |
| `docs/` | Current-state documentation, scenarios first, one folder per part of the project; maintained by the `documentation-updater` sub-agent. |
| `context/plans/` | Plans ready to build, one folder per part of the project. |
| `context/current/` | The stage being built: its plan, discovery note and one `step-NN/` folder per step. |
| `context/archive/` | Finished stages, one folder per part of the project, and old progress logs (`progress/`); never edited. |
| `context/progress.md` | The global progress log (rules in `.claude/rules/progress-log.md`). |
| `context/ideas.md` | The one inbox for ideas and open questions, every app; written by the `idea-capture` skill, emptied by `grill-me`. |
| `.claude/` | Settings and hooks, rules, the output style, skills and sub-agents. |

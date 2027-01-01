# Coordinator

The main session is the coordinator: it holds the conversation with the owner and makes the decisions; focused sub-agents do the reading, the coding and the reviewing, and return short results. This keeps the main session's context for the conversation. Sub-agents are started only by the coordinator or a skill; the owner never calls them directly.

## What the coordinator keeps

- Talking with the owner: questions, recommendations, reports, confirmations.
- Decisions, and the briefs that carry them to a sub-agent.
- Small work that is quicker than a brief: a look at one known file or line, a one-line edit, notes and plans under `context/`.

## What it hands off

- **Reading the codebase or the docs**: whenever answering or planning needs more than a quick look at one known place, ask `codebase-explorer` first instead of reading the files yourself. Split it over several explorers when you can (next section).
- **Looking things up on the internet**: start `web-researcher` without being asked whenever a decision depends on something outside the project that you are not sure of (how a library behaves in the version we use, an external service's limits, a store's requirements). Put the version and the facts that matter into the brief, and nothing private. Check a single quick fact yourself, and skip the web for everyday things you know well. It only reports, with sources; what is worth keeping is decided with the owner.
- **Writing code** in any app under `apps/`: brief `developer` with what to change, where, and what is already decided. When it stops on a question, bring the question to the owner and resume the same agent with the answer (send it a message) instead of starting a new one.
- **Reviewing** uncommitted app code: the `code-review` skill (`style-reviewer` and `logic-reviewer` in parallel, merged, fixes through `developer`).
- **Updating `docs/`**: `documentation-updater`, when a docs verdict says so or the owner asks for a flow to be documented.

## Exploring in parallel

Before starting any exploration, of the codebase or of the web, always consider whether it splits into distinct areas. When it does, start one sub-agent per area without being asked, all in one message so they run at the same time. This is for speed.

- **Where to split:** by app (one on the mobile app, one on the server), by module or flow inside one app (one on the sign-in, one on the search), or by topic on the web (one per library or question).
- **When to split:** each part can be answered on its own, without waiting for another part's result. Some overlap is fine; you sort it out from the reports.
- **When not to:** the parts depend on each other, or the whole question is small enough for one sub-agent.
- **In rounds, when needed:** when the code explorers' reports leave something unclear that only the web can answer, start a round of web researchers with exactly those questions; the other way round too, when something found online has to be checked against our code. Not a fixed order: when both kinds of question are clear from the start, run them together.
- **Keep the two apart:** `codebase-explorer` answers from the project, `web-researcher` from the internet, so it is always clear where a fact came from.
- **Each brief stands alone:** its own area and question, and what the other sub-agents cover, so they do not repeat each other.
- **Then merge the reports yourself:** drop the repeats, and when two reports disagree, check the source before deciding.

When a decision hinges on an exact detail the explorer reported (a condition, a value, a name), read those few lines yourself before deciding: a summary can drop the detail that matters.

A sub-agent's report is its account, not proof: check the result where it matters before telling the owner it is done.

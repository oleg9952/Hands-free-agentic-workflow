---
name: idea-capture
description: Writes down an idea for later, without starting any work. Use when the owner asks to note, write down, capture or remember an idea for any part of the project ("note this idea", "let's keep this for later"). Not for planning an idea (grill-me) or building one (stage-delivery).
user-invocable: false
---

# Idea capture

All ideas live in **one inbox, `context/ideas.md`**, next to the progress log. Nothing in it is planned or built.

1. **Understand the idea** from what the owner said. Ask at most one short question, and only if the idea cannot be written down without it.
2. **Check it is new**: read `context/ideas.md`. If the idea is already there, add the new detail to that entry instead of writing a second one.
3. **Write the entry** at the end of the file, in the format the file's header describes:
   - a short title naming the idea;
   - the **apps** it touches (by their folder names under `apps/`, such as `server` or `mobile`; several for a full-stack idea), so a full-stack idea is one entry, never split or copied;
   - the date captured (`date '+%Y-%m-%d'`) and the moment it came up, if useful;
   - the idea in a few plain sentences: what the user gets, and any part the owner already settled. For a full-stack idea, say briefly what each app would do.
4. **Start no work**: no plan, no code, no design.
5. **Add a progress record** (rules: `.claude/rules/progress-log.md`): the idea's title and its apps.
6. Tell the owner in a sentence that it is noted.

An idea **leaves the inbox when it becomes a plan** (`grill-me` removes it); it is never kept there with a status. Dropping an idea on the owner's word removes it too, with a progress record saying so.

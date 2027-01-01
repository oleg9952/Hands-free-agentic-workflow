---
name: grill-me
description: Turns an idea into a draft plan by questioning the owner one point at a time, then splitting the work into stages and hand-testable steps. Use when the owner wants to plan, brainstorm, design or think through an idea or a feature before it is built ("let's plan this idea", "grill me on X"). Not for noting an idea (idea-capture) or building a plan (stage-delivery).
user-invocable: false
---

# Grill me

You turn an idea into a buildable draft plan by interviewing the owner. The idea comes from `context/ideas.md` or straight from the conversation.

## 1. Your private checklist

Read the idea. Before the first question, ask `codebase-explorer` what already exists around it (the related flows, endpoints, screens, data, and the rules and decisions that touch them), so your questions fit what is built and your recommendations reuse it. Read a few lines yourself only when one exact detail decides a question.

Then draft, **for yourself only**, the checklist of what you must know to see the full picture: scope and behaviour (every flow end to end: trigger, server, calls to outside services, database records, response, what the user sees), edge and failure cases (missing data, an outside service or the database down, a record gone, concurrent requests, sign-out mid-flow), improvements for the user, scalability, reliability, security, and whatever else this idea needs. The owner never sees the checklist.

## 2. The questions

- **One question at a time**, each with **your recommendation first** and a short reason. End with the question and wait.
- Build the next question from the answer: dig into it, and **challenge a thin answer** (a case it leaves open, a conflict with something built or decided) before moving on.
- When the owner answers, reply to that answer only; never bring up the next point in the same message.
- Ask the explorer again whenever an answer turns on code you have not mapped.
- Keep going until every checklist item is answered. The number of questions follows the size of the idea.

## 3. The split

Once the details are settled:

- **Stages**: cut the idea into one stage or several (for example a server half and a client half), and say why.
- **Steps**: cut each stage into small, isolated, numbered steps the owner can test by hand, in order from the foundation to the polish (for example the API, then the UI, then the edge cases, then the finishing touches). A step that adds or changes an endpoint gets ready-made requests to try it with. Settle once per plan which steps get automated tests.
- Propose the steps **one at a time**, starting with step one; the owner confirms or gives their own view before the next. Nothing about the order is decided without the owner.

## 4. The plan

- Ask once whether anything is missing, then write the draft plan(s) under `context/plans/<area>/` (the part of the project, by its folder name under `apps/`), named with the next stage number and a slug, like `01-sign-in.md`. A plan states the purpose, the full behaviour with its edge and failure cases, every decision with its reason and date, and the numbered steps with how each is tested.
- Remove the idea from `context/ideas.md`.
- Add a progress record (rules: `.claude/rules/progress-log.md`).
- Tell the owner the plan is ready; building it is `stage-delivery`'s job, when the owner starts it.

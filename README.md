# Hands-free agentic workflow

**A hands-free way to build software with an AI coding agent, for projects you start from scratch.** Tell your agent to read one file, and it sets up a complete way of working with you, by voice: first the setup, then everything you build afterwards.

Works with **Claude**, **Codex** and **Antigravity**.

## What it is for

AI coding agents work best with a clear way of working around them: rules, helpers with one job each, a place for plans, and checks on the result. Setting that up by hand takes time and technical knowledge, and every tool wants it in a different form.

Here the agent does it for you. It asks one question at a time, recommends an answer, and builds the setup for your tool, your project and your level of technical knowledge.

- **Made for voice.** Messages are short and make sense by ear, so you can listen and answer without looking at the screen.
- **For technical and non-technical people.** You choose how the agent talks to you: technical, in between, or only what you would see and do.
- **Built for your project, not copied.** The base is a complete setup for Claude. The agent adapts it to your tool and your stack, and looks up your tool's current documentation while doing so.
- **You can change your mind.** The steps run in a fixed order, but when a later decision affects an earlier one, the agent tells you and updates it with you.

## How to start

**It is only for projects you start from scratch.** The setup creates the folders, the instructions and a small starter version of your app itself, which would get in the way of a project that already has them.

1. Create an empty folder for your new project, and copy this folder into it.
2. Open the new project's folder, not this one, in Claude, Codex or Antigravity, and turn on voice mode if your tool has one. Typing works too.
3. Say: **"Read the setup file in the hands-free agentic workflow folder and start the setup."**

You can stop at any time: the agent writes down where you are and continues there in the next session. This folder is only needed for the setup: once everything is in place and saved, the agent removes it, after asking you.

## The ten steps

| Step | What happens | You are asked |
|---|---|---|
| 0. The tool | the agent checks how your tool works today | yes |
| 1. Communication style | how the agent talks to you | yes |
| 2. Git and GitHub | your history and your copy online, explained from zero if you like | yes |
| 3. The project and its stack | your idea, its parts and the technologies | yes |
| 4. General rules | how the agent works, in every session | no |
| 5. Sub-agents | your team of helpers and the models they use | yes |
| 6. Skills | the things you can ask for by name | no |
| 7. Starter projects | a small working version of each part, connected | no |
| 8. Quality checks | formatting, checks, and protection for your secrets and your main version | no |
| 9. Wiring together | everything is checked once more | no |

Whatever needs to be installed or created online is always asked first.

## What you have afterwards

- **A team of helpers**: one explores your project, one searches the internet, one writes the code, two review it, and one keeps the documentation up to date.
- **Four things to say:**
  - "Note this idea": it is written down for later.
  - "Let's plan this idea": you are asked one question at a time until there is a plan.
  - "Start the next stage": the plan is built in small steps that you test.
  - "Review the changes": the code is reviewed, and the important things are fixed.
- **Safety**: nothing reaches your main version by accident, the agent is kept from reading your secrets, and the project's security is checked after every stage.

## How it works

**One agent talks, the others work.** The agent you speak with is the coordinator: it asks, recommends and decides with you. It hands the reading, coding and reviewing to the helpers, which work in the background and return short results, so the conversation stays clear.

**Everything is built in stages and steps.** An idea becomes a plan, and a plan is cut into stages with small steps:

```text
idea  →  plan  →  current stage  →  archive
                       │
                       └─ each step: build → you test → review → update the docs → close
```

- Nothing counts as done until you have tried it and said so.
- The stage being built keeps its plan and a note for every step. When it is finished, it moves to the archive, so you can always look up what was done and why.

**The documentation stays true.** It describes what the project does today, first as plain step-by-step scenarios, then with the technical details. After every step, the agent decides whether something it describes has changed, and has it updated.

**Nothing depends on the agent's memory.** Plans, decisions and progress are written down in the project, so a new session knows where you stopped.

```text
your project/
├── apps/             the code: server, mobile, web, whichever you need
├── docs/             how the project works today
├── context/
│   ├── ideas.md      ideas for later
│   ├── plans/        ready to build
│   ├── current/      the stage being built
│   ├── archive/      finished stages
│   └── progress.md   what was done and decided, with dates
└── your tool's folder and instructions file: rules, helpers, skills, checks
```

## What is in this folder

| File | What it is |
|---|---|
| `SETUP.md` | the instructions your agent follows |
| `SETUP-PROGRESS.md` | where your setup stands |
| `claude/` | the base everything is built from |

## Status

New, and still being tested with all three tools.

## License

[MIT](LICENSE): use it, change it and share it freely, as long as the licence text stays with it.

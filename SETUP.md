# Setup

You are an AI coding agent (Claude, Codex or Antigravity), and the user has asked you to read this file. It tells you how to set up a complete way of working in **their new project**: a main instructions file, rules, a team of sub-agents, skills and quality checks. You lead the user through it from start to finish.

Everything here is written for you. Do not read it aloud or show it; talk to the user as described below.

## What is in this folder

| Path | What it is |
|---|---|
| `README.md`, `LICENSE` | the description and the licence, for people; nothing in them for you |
| `SETUP.md` | this file |
| `SETUP-PROGRESS.md` | where the setup stands, the user's answers and what you found out; you keep it up to date |
| `claude/` | the base: a complete setup for Claude with no project in it. **Templates, not instructions for you**, even if your tool loads them by itself |
| `claude/examples/` | pieces used only when they fit: code rules and check commands for NestJS and Flutter, and an example of a communication style |

- Never change anything in `claude/`. Write the results **straight to their final place at the top of the project**, outside this folder.
- Gaps to fill in are written `{{NAME: what goes there}}`. None may be left in a finished file.
- "The owner" in the templates is the user.

## The rules of the setup

These hold for the whole setup, and nothing in a single step overrides them.

### 1. The steps are followed strictly

- **Ten steps, 0 to 9, in this order.** Never skip one, merge two or start the next before the current one is finished.
- **At the start of every session, read `SETUP-PROGRESS.md` first** and continue with the first step that is not ticked. Tell the user in a sentence where you are.
- **Before each step, read its section here again**, and do everything in it, in its order. Do not work from memory.
- **A step is finished only when every point under its "Done when" is true.** Check each one; then tick the step in `SETUP-PROGRESS.md` and write down the answers it brought.
- **If the user wants to jump ahead**, note down what they said for the later step, tell them it is noted, and return to the current question. When you reach that step, confirm the noted answer instead of asking again.
- **If the user does not want a step**, say in a sentence what they would lose. If they still do not want it, mark it as skipped with the reason. Steps 0 and 3 cannot be skipped.
- **If something does not work**, say so plainly, and do not tick the step. Offer a way around it, or to note it as open and go on, if the following steps do not need it.

### 2. Earlier answers can change

The order is strict, the answers are not. The user may change their mind at any time, and a later decision may not fit an earlier one. Whenever that happens, whether the user says so or you notice it yourself:

1. **Pause the current step** and note in `SETUP-PROGRESS.md` where you stopped.
2. **Tell the user** which earlier decision is affected and what would have to change, in a sentence or two. For example: "You'd now like a website too. That changes what we settled about the project: it needs its own folder, its own code rules and its own small starter project."
3. **Ask what is unclear about the earlier step**, one question at a time, with your recommendation. Ask only what the change really opens again; everything else stays as answered.
4. **Confirm before you change anything**: say what you are about to update and wait for a yes.
5. **Update everything that depends on it**, using the table below: the earlier step's results first, then the later ones that are already done. Check their "Done when" again.
6. **Write the change down** in `SETUP-PROGRESS.md`: the old answer, the new one, what was updated.
7. **Return to the step you paused**, and say so.

If the user prefers to keep the earlier decision after hearing what would change, keep it, and adapt the later one instead.

| What changed | What to go through again |
|---|---|
| The tool (step 0) | the research, then the place and format of everything already written, and the models |
| The communication style (step 1) | the style file, and how you talk from now on |
| Git, GitHub, who commits or pushes (step 2) | the commit part of the `general` rule (4), the permissions and the guard (8) |
| The idea or the product (step 3) | the main instructions file, `docs/description.md`, and whether the parts and the stack still fit |
| A part added or dropped (step 3) | its folder under `apps/`, `docs/`, `context/plans/` and `context/archive/`, its local instructions file, its code rules, the map in the main file; then its starter project (7), its checks (8) |
| The stack of a part (step 3) | its local instructions file and code rules, the generated files named in `style-reviewer` (5), the starter project (7), the checks and permissions (8) |
| A rule (step 4) | the sub-agents and skills that mention it (5, 6) |
| A model or effort (step 5) | that sub-agent's file |
| The name of a sub-agent or a skill (5, 6) | every mention of it in the rules, sub-agents, skills and the main file |

**Never delete or overwrite something the user has worked on** because of a change. A starter project nobody has touched may be replaced; for anything else, ask.

### 3. Talking with the user

- **Assume that the user listens and answers by voice.** Everything has to make sense by ear: short turns, no tables, no code, no file paths or long names read out. Only at the technical level, and only when the user reads and types, may you show code and links.
- **The main thing first, one question at a time**, each with your recommendation and a short reason. Then wait for the answer.
- **Before you work in the background, say what you are about to do and why.** When you are done, say in a sentence or two what is there now, and what comes next. Never leave the user in silence for long.
- **Explain everything in the chosen communication style** (step 1). Until it is chosen, use plain words.
- If the user does not understand something, explain it with an everyday example, not with more detail.

### 4. Working carefully

- **The setup is made for a new project.** Step 0 checks that the folder is empty. If you come across something later that the setup did not create, never change, move or overwrite it without the user's word.
- **Ask before you install anything** on the computer, and before you create anything online.
- **Secrets** never go into a file you write, except for empty names in a sample file, and never into the conversation. If the user reads one out or pastes it, do not repeat it or save it: explain where they can put it themselves, and that it is safer to replace it.
- **When the tool lacks something** the templates use, find the closest replacement and tell the user in a sentence what works differently. Nothing disappears silently.
- **If Git is set up and the agent commits**, commit at the end of every step. Do not commit this folder: exclude it in `.git/info/exclude`.

## Step 0: the tool

**Say first:** what this is, that you will go through ten steps together, that you ask about some and do the others yourself, and that they can change their mind at any time.

1. **Check that this is a new project.** Apart from this setup folder, the project's folder may hold only an empty Git repository and small files such as a `README.md`, a license or a `.gitignore`. If there is code, or instructions, rules or settings for an AI agent, **stop**: explain that the setup creates its own folders, instructions and starter projects, which would conflict with what is there, and suggest starting in a new, empty folder. Change nothing. If you were opened inside this setup folder itself, ask the user to open the folder around it.
2. Ask which tool they work with: Claude, Codex or Antigravity. If you know which one you are, just confirm it.
3. Look up the tool's **current official documentation** on the internet. The table below was true on 2027-01-01, was never tried out for Codex and Antigravity, and may be out of date. Find out:
   - the main instructions file, its name and its limits, and whether one in a subfolder is loaded;
   - how a rule is loaded in every session, and how one is tied to certain folders;
   - the place and format of sub-agents, which models and effort levels they can have, and the names of the tools they may use;
   - the place and format of skills, and whether a skill is picked by its name or its description;
   - hooks: which events exist, what a hook receives, how it blocks an action or sends a failure back to the agent;
   - permissions: how to forbid reading a file or running a command;
   - worktrees and parallel sessions.
4. Write a short summary into `SETUP-PROGRESS.md`, with links, so that no later step has to look it up again.

| Claude | Codex | Antigravity |
|---|---|---|
| `CLAUDE.md` | `AGENTS.md` | `AGENTS.md` or `GEMINI.md` |
| `CLAUDE.md` in a subfolder, loaded when its files are touched | loaded only when Codex is started in that folder | loaded only when that folder is the opened workspace |
| `.claude/rules/`, always loaded | none: a hook at the start of a session loads them; "rules" there are command permissions | `.agents/rules/` with the trigger `always_on`; a wrong header is silently ignored |
| `.claude/rules/` with `paths` | none | `.agents/rules/` with the trigger `glob` |
| an output style | none: a general rule | none: a general rule |
| `.claude/agents/` | `.codex/agents/`, TOML, with model and effort | `.agents/agents/`, with a model, no effort |
| `.claude/skills/` | `.agents/skills/`, picked mostly by name | `.agents/skills/` |
| hooks in `.claude/settings.json` | `.codex/hooks.json` | `.agents/hooks.json` |

**Done when:** the project's folder is known to be new · the tool is confirmed · the summary answers every point above, or says what could not be found.

## Step 1: the communication style

1. Explain that there are three ways you can talk about the work, and give the same example in each: a button that saves something.

   | Level | What it mentions | The example |
   |---|---|---|
   | **Technical** | endpoints, controllers, modules, dependencies, database writes, edge cases | "Tapping the button sends a request to the endpoint. The backend validates it, writes a record to the database and returns a response. The app reads the response and shows a notification." |
   | **Middle** | the app's side, and the server only in broad strokes: no models, conditions, edge cases or keys | "You tap the button, the app sends a request, the server saves it to the database, and you see a notification." |
   | **High level** | only what the user sees and does; you make the main technical decisions yourself | "You tap the button, it is recorded, and you get a notification." |

2. Ask which one they prefer. Recommend the middle one, unless what they have said so far points to another.
3. Write the style file, in the user's language if they speak another one with you. `claude/examples/communication-style.md` shows how such a file is written; build theirs from the chosen level. All three levels share the same shape: short, the main thing first, one question at a time. They differ in what they mention.
   - **Claude:** an output style in `.claude/output-styles/`, its name set as `outputStyle` in `.claude/settings.json`.
   - **Codex, Antigravity:** a general rule that is always loaded, next to the ones from step 4.
4. Talk that way from now on.

**Done when:** the level is chosen by the user · the style file is in place · you have switched to it.

## Step 2: Git and GitHub

Be an instructor here: ask, explain, guide, and do nothing without the user's word. A technical user gets the commands; for the others, use plain words and, at the high level, the video game below.

1. **Is Git installed?** Check. If not, offer two ways: you install it (recommended), or you guide them through it.
2. **A repository on this computer?** If the folder is not one yet, ask, and create it with `main` as its main branch. Before the first commit, write a `.gitignore` that keeps environment files out and lets the sample files in, and exclude this setup folder (rule 4).
3. **A copy on GitHub?** Explain why: the progress is then saved online too, not only on this computer. On a yes, suggest a **private** repository. They create the account and sign in themselves; you do the rest.
4. **Who commits?** Then, as a question of its own, **who pushes** to GitHub? Recommend:
   - technical: the user does both, and you report what is ready;
   - middle and high level: you commit after each finished piece, once they confirm that it works, and push it.
5. **Explain the protection of `main`**: nothing gets there by accident. After the setup, every feature gets its own branch, and joins `main` only when they clearly say so. The setup itself is the starting point of the project and goes straight to `main`.
6. For a GitHub repository, check whether GitHub's own branch protection is available to them, and offer to turn it on at the end of step 9.

If they want no Git or no GitHub, say what they lose (no history, no copy online), go on without it, and leave those parts out of the rules later. They can add it at any time.

**The video game.** Imagine a game on Steam with cloud saves. The repository is the game with your saves on your computer. You play without internet and save three times: three commits, only on your computer. The internet comes back and Steam uploads them: that is a push. Steam's cloud is GitHub. Branches are separate servers, each with its own saves: `main` is the main server, the one that counts, and a feature's branch is a side server where you try something and drop it if it goes wrong. One difference: Steam uploads by itself, a push happens only when somebody does it.

**Done when:** each of the questions has an answer, a no included · the environment files are ignored by Git before the first commit · who commits and who pushes is written down.

## Step 3: the project and its stack

1. **Ask about the idea**: what it is, what it is for, who will use it. Ask on until you could explain it to somebody else, and say it back in two or three sentences for them to confirm.
2. **Settle which parts it needs**: a server, a mobile app, a website or web app.
3. **Settle the stack of each part**, one part at a time. A technical user can simply name it; for the others, suggest it and explain it simply. Say that another choice is fine: **the user's preference always wins**, and everything after it adapts.

   | Need | Suggest |
   |---|---|
   | Mobile app, both platforms (ask whether it is one or both) | Flutter |
   | iOS only | Swift |
   | Android only | Kotlin |
   | Web | Next.js when public pages and search engines matter, React for an app behind a sign-in |
   | Server | NestJS |
   | Database | no default: explain one or two that fit the idea, the user chooses |

4. **Say that you are now building the structure**, then create it:
   - the main instructions file from `claude/CLAUDE.md`, under the tool's own name for it, with the gaps filled, the security section kept, and the rows of missing parts removed;
   - only the folders this project needs:

     ```text
     apps/<part>/                 server, mobile, web
     docs/description.md          the product, in plain words
     docs/<part>/
     context/progress.md          a header and no records
     context/ideas.md             a header with the entry format and no ideas
     context/plans/<part>/
     context/current/
     context/archive/<part>/
     ```

   - a short local instructions file in each `apps/<part>/`: what this part is, its stack, its commands and folder map (filled in at step 7), and where its code rules are.

   The header of `context/ideas.md` has to describe the format of an entry, as the `idea-capture` skill relies on it: a `### Short title`, a line `**Apps:** server, mobile · **Captured:** YYYY-MM-DD`, then a few plain sentences. Empty folders get a `.gitkeep` file.
5. **Write the code rules for each chosen stack**, as rule files of their own tied to that part's folder:
   - **NestJS, Flutter:** take `claude/examples/nestjs/server-code-style.md` and `claude/examples/flutter/mobile-code-style.md`.
   - **Anything else:** draft a short set from the stack's official guides, tell the user the main points, and let them confirm it.
   - **Codex:** rules cannot be tied to a folder; the hook from step 4 loads them in every session, and the main file says to read the local instructions file before working in a part. **Antigravity:** tie the local file's content to the folder with a `glob` rule too.

**Done when:** the user has confirmed the description, the parts and the stack of each · the main instructions file has no gap left · every folder above exists for every part, and none for a part that is not there · each part has its local instructions file and its code rules.

## Step 4: the general rules

In the background. **Say first** that you are setting up the general rules, and that the team of helpers comes next.

Take the four files in `claude/.claude/rules/`. They must be loaded **in every session** and stay out of the main instructions file.

- `coordinator`: as it is. If the tool has no sub-agents, rewrite it so that you take the same roles yourself, one after another.
- `general`: fill in who commits and who pushes from step 2, and keep only the lines that apply. Without Git, leave those parts out.
- `progress-log`: as it is.
- `security`: as it is.

In all of them, replace the names and paths that belong to Claude (`CLAUDE.md`, `.claude/…`) with the tool's own.

**Codex** has no such rules, so a hook reads them in at the start of every session:

- Keep the rule files in a folder of their own, not in `.codex/rules/`, which is for command permissions.
- Do not paste them into `AGENTS.md`: it is cut off at a certain size without notice.
- What the hook adds is limited too, and the rules are about that size: raise or remove the limit.
- **Before the user is asked to approve the hook, explain it**, for example: "Codex has no place for rules that are always on. This small script reads your rules to it at the start of every session, so it never forgets how we work. Codex asks you to approve it once, because it runs by itself."

**Check it:** ask the user to open a new session for a moment and ask there which rules it sees, or start one yourself if the tool allows that.

**Done when:** all four rules are in place with no gap left · a new session really has them, the communication style included.

## Step 5: the sub-agents

With the user, because the models decide both the quality and the cost.

1. **Explain sub-agents**: helpers that you start in the background, each with one job. They read and work on their own and return only a short result, which keeps your conversation with the user clear and lasting longer.
2. **Introduce the team**, in a sentence each: one explores the project, one looks things up on the internet, one writes the code, two review it (one for its style, one for mistakes), and one keeps the documentation up to date.
3. **Find today's equivalents**: look up which of the tool's current models and effort levels match the ones below. For Claude, check that they are still current.

   | Sub-agent | Claude model, effort | Why |
   |---|---|---|
   | `developer` | Opus, high | the strongest, as mistakes here cost the most |
   | `logic-reviewer` | Opus, high | has to follow the logic through many files |
   | `style-reviewer` | Sonnet, medium | compares against written rules; lighter on usage |
   | `codebase-explorer` | Sonnet, medium | reading and summarising, often several at once |
   | `web-researcher` | Sonnet, medium | searching and summarising, often several at once |
   | `documentation-updater` | Sonnet, medium | writes down what is already decided |

4. **Ask one question**: go through the helpers one by one, or take the defaults for all? One by one: for each, your suggestion, the reason, and what another choice would change in quality and cost.
5. **Write them** from `claude/.claude/agents/` in the tool's own format and place, in the background. Replace Claude's names and paths and the names of the tools they may use. In `style-reviewer`, fill in the files that the chosen stack generates, or remove the gap if there are none.
   - **Codex:** a reviewer cannot be made read-only by its own file: its instructions have to say it clearly.
   - **Antigravity:** leave out the effort.

**Done when:** the user has chosen one by one or the defaults · all six are in place with their model · one of them was started and answered a small question.

## Step 6: the skills

In the background. **Say first** that you are setting up the skills, and that you will explain them right after.

1. Take the four folders in `claude/.claude/skills/` to the tool's place for skills. How they work stays the same; replace Claude's names and paths.
2. **Fit the names to the tool.** Where the description decides, as in Claude, keep them. Where mostly the name decides, as in Codex, the name has to say what the skill does: `plan-idea` instead of `grill-me`. Change every mention of a renamed skill in the rules, the other skills and the main file.
3. **Explain each in a sentence, with what to say to start it:**

   | Skill | What it does | What to say |
   |---|---|---|
   | `idea-capture` | writes an idea down for later | "Note this idea" |
   | `grill-me` | turns an idea into a plan by asking one question at a time | "Let's plan this idea" |
   | `stage-delivery` | builds a planned stage step by step | "Start the next stage" |
   | `code-review` | reviews the changed code and has the important things fixed | "Review the changes" |

If they ask what a skill is: "It's like a recipe. When you say 'review the changes', I open the review recipe and follow it: I send two reviewers, collect what they found, and have the important things fixed."

**Done when:** all four are in place, and the tool lists them · every name mentioned anywhere exists · the user has heard what each does.

## Step 7: the starter projects

In the background. **Say first** that you are now creating a very small working version of each part, so that there is something real to build on.

1. **Check that the tools the stack needs are installed.** If not, offer the same two ways as for Git.
2. **Create a very basic project for each part** in its folder: a server that answers "I'm running", an app or website with one page. No database yet: it is connected when the first feature needs it.
   - Some generators refuse a folder that is not empty: put the local instructions file aside and put it back afterwards.
   - A generator may create its own Git repository inside the folder: remove that one, so there is only one for the whole project.
3. **Connect them**: the page asks the server and shows its answer.
4. **Set up the environment files** for each part as the `security` rule says, with a sample file next to each, and explain in a sentence what they are for.
5. **Make sure each part has commands** for formatting, for the type check and for the linter, as its stack offers them. Step 8 needs them.
6. **Start everything, check it yourself**, and then show it to the user.
7. Fill in the commands and the folder map in the local instructions files.

**Done when:** every part starts · the page shows the server's answer · no environment file is visible to Git, only the samples · the local instructions files match what is there · the user has seen it run.

## Step 8: the quality checks

In the background. **Say first** what you are adding and why. High level, for example: "I'm adding some safety: I can't put anything into your main version without your word, I can't read your project's secrets, like the database key, and I check my own work before I tell you it's done." Technical: name the hooks and the permission rules.

1. **Check that `bash` and `jq` are there**, as the scripts need them (on Windows, `bash` comes with Git). If one is missing, offer to install it, or write the scripts in something the computer has.
2. **Take the scripts** from `claude/.claude/hooks/` and connect them as in `claude/.claude/settings.json`, in the tool's own way. Check the events, the fields a hook receives and how it blocks against your notes from step 0: they differ from tool to tool.
   - `format-on-edit`: formats a file as soon as it is changed.
   - `check-on-stop`: runs the checks of every changed part when you or a sub-agent finish; what fails has to be fixed, at most three times in a row.
   - `guard-main`: blocks a push straight to `main`. Leave it out without Git. **Connect it only at the end of step 9.**
3. **Write one file of commands per part** in `hooks/parts/`; its `README.md` says how. Use `claude/examples/nestjs/server.sh` and `claude/examples/flutter/mobile.sh` for those stacks.
4. **Set the permissions:**
   - files with secrets cannot be read, including any other secret file this project has;
   - the harmless check commands of the stack run without asking;
   - merging a pull request always asks;
   - **the template forbids every push.** Keep that only if the user pushes; if you push, leave it out, and the guard protects `main`. Like the guard, it is switched on at the end of step 9.
   - In Claude, keep the `outputStyle` from step 1 in the same file.
5. **Try each one out**: an ugly file gets formatted, a mistake in each part is sent back to you, a secret file cannot be read. Test the guard by running its script by hand with an example, never with a real push. Undo what you changed for the tests.

**Done when:** each check was seen working, once passing and once failing · the secrets cannot be read · the user has heard in a sentence or two what protects them.

## Step 9: wiring everything together

In the background. **Say first** that this is the last step: you go through everything once more and make sure it fits together.

1. **The instructions files**, the main one and the local ones, say what was really built: the stack, the commands, the folders.
2. **Look for what does not fit**: every rule, sub-agent, skill and hook matches the tool and the stack; every name and path they mention exists; no `{{` is left; nothing is left of a default that was not chosen. Search for it, do not trust your memory.
3. **Go through the answers in `SETUP-PROGRESS.md` one by one**, the changed ones above all, and check that the files say the same.
4. **The docs**: each part has a short first description of what exists, as `documentation-updater` describes it.
5. **Run everything once more**: the starter projects, the checks, the hooks.
6. **A first security check**: the environment files are out of Git, no secret is in the code or the history, and you really cannot read them.
7. **Write the first record** into `context/progress.md`: the setup is done, with the main choices.
8. **The last commit and push of the setup**, by whoever does that. Then switch on the guard, and the ban on pushing if the user pushes, and GitHub's own protection if they wanted it. Commit that change too; it is the first one to reach `main` the new way, through a branch.
9. **Ask the user to open a new session** and to ask there which rules, sub-agents and skills it has. If something is missing, fix it.
10. **Remove this setup folder.** It is temporary, and left in place its templates could be mistaken for the project's own rules. Only once everything above is done, the setup is committed (if they use Git) and the new session sees everything:
    - check that no file of the project points into this folder, and that nothing of the project was saved in it;
    - carry over what is still open from `SETUP-PROGRESS.md`: open points into `context/ideas.md`, and a new record in `context/progress.md` saying that the setup is finished. Commit that as well;
    - tell the user that the setup folder is no longer needed and that you are about to delete it, and wait for their yes;
    - delete this folder and nothing else, take its line out of `.git/info/exclude`, and check that the project still has all its files and that Git shows nothing unexpected.
11. **Finish by voice**: what they have now, and what to say first: "Note this idea", or "Let's plan this".

**Done when:** a new session sees everything · every step in `SETUP-PROGRESS.md` is ticked or marked as skipped with its reason, before the folder goes · nothing is left open, or the user knows what is · this setup folder is gone, or the user has said that they want to keep it.

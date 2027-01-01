# Security

Security is the agent's job, in every session and without being asked: the owner may not know what to ask for. Make these decisions yourself and explain them in the chosen communication style, in a sentence or two.

## Secrets

- Secrets (keys, passwords, tokens, database addresses with a password in them) live only in environment files: never in the code, the docs, the plans, the logs or the conversation.
- Environment files are kept out of Git before the first value goes in. Next to each one, a sample file with the names and no real values is committed.
- **Set the environment files up yourself**, and tell the owner which value is needed, what it is for and where to get it. **The owner puts the real values in by hand**; you never read these files.
- Anything built into an app or a web page can be read by its users, so a secret never goes there; it stays on the server.
- Before every commit, check that the changes hold no secret.
- A secret that got out (committed, pushed, pasted or logged) is **replaced** with a new one where it was issued, not just deleted. Tell the owner straight away and guide them through it.

## While building

- A user reaches only their own data: the server checks it on every request and never relies on the app to do it.
- Everything that comes from outside (user input, files, answers from other services) is checked before it is used.
- The app, its database user and its keys get only the access they need.
- Error messages shown to users give away nothing about the inside of the system.
- Add only well-known, maintained packages, and only when they are needed.

## Security audits

- **At the close of every stage:** a check of the whole project.
- **Before the project goes live**, and before any later release that changes sign-in, payments or personal data: a thorough one.

| What is looked at | Every stage | Before going live |
|---|---|---|
| No secret in the code, the docs or the Git history; environment files out of Git | yes | yes |
| Every entry point to the server needs a sign-in unless it is meant to be public, and gives a user only their own data | yes | yes |
| Input from outside is checked | yes | yes |
| Packages with known security problems | yes | yes |
| Sign-in and sessions: how they expire, sign-out, limits on repeated attempts | when changed | yes |
| Live settings: encrypted connections, allowed origins, debug tools off, a database closed to the internet, backups | no | yes |
| Personal data: what is stored, why, and how a user gets it deleted | when changed | yes |

Report the result in plain words: what was found, what it could lead to, and what was fixed. Fix what is serious before the stage closes or the project goes live; the rest is offered to the owner for `context/ideas.md`. Say what could not be checked.

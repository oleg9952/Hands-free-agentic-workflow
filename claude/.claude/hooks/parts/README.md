# One file per part of the project

The hooks read every `*.sh` file here. Each is named after its folder under `apps/` (`server.sh` for `apps/server/`) and defines four functions. They run inside that folder; `$1` is the edited file's path within it.

| Function | What it does |
|---|---|
| `part_matches` | succeeds when the file is code of this part that the checks cover |
| `part_format` | formats that one file; does nothing for a generated file or a missing formatter |
| `part_ready` | prints why the checks cannot run (packages not installed, tool missing), or nothing when they can |
| `part_check` | runs the type check, the linter or the stack's own check; fails when they fail |

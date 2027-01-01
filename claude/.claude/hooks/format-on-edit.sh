#!/usr/bin/env bash
# PostToolUse hook (Write|Edit): formats only the file that was just edited and
# remembers which part of the project was touched, so the stop hook knows what
# to check. The commands for each part are in hooks/parts/<part>.sh.
# A formatter error (usually a syntax mistake) goes back to the agent (exit 2).

input=$(cat)
file=$(printf '%s' "$input" | jq -r '.tool_input.file_path // .tool_response.filePath // empty')
session=$(printf '%s' "$input" | jq -r '.session_id // "unknown"')
root="${CLAUDE_PROJECT_DIR:-$(pwd)}"

[ -n "$file" ] && [ -f "$file" ] || exit 0

case "$file" in
  "$root"/apps/*/*) ;;
  *) exit 0 ;;
esac

inside="${file#"$root"/apps/}"
part="${inside%%/*}"
path="${inside#*/}"
commands="$root/.claude/hooks/parts/$part.sh"
[ -f "$commands" ] || exit 0

cd "$root/apps/$part" || exit 0
. "$commands"
part_matches "$path" || exit 0

state_dir="${TMPDIR:-/tmp}/claude-hooks"
mkdir -p "$state_dir"
echo "$part" >> "$state_dir/$session.touched"

if ! out=$(part_format "$path" 2>&1); then
  echo "The formatter could not format $file:" >&2
  echo "$out" >&2
  exit 2
fi
exit 0

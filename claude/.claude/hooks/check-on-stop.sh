#!/usr/bin/env bash
# Stop / SubagentStop hook: when the agent finishes, runs the checks of each
# part of the project it edited in this session (the commands are in
# hooks/parts/<part>.sh). A failure goes back to the agent (exit 2), which then
# cannot finish until it fixes it. Loop guard: after 3 blocked attempts in a row
# the agent may stop, and the owner is told the checks still fail.

input=$(cat)
session=$(printf '%s' "$input" | jq -r '.session_id // "unknown"')
active=$(printf '%s' "$input" | jq -r '.stop_hook_active // false')
root="${CLAUDE_PROJECT_DIR:-$(pwd)}"

state_dir="${TMPDIR:-/tmp}/claude-hooks"
touched="$state_dir/$session.touched"
attempts_file="$state_dir/$session.attempts"
max_attempts=3

[ -f "$touched" ] || exit 0

if [ "$active" = "true" ]; then
  attempts=$(( $(cat "$attempts_file" 2>/dev/null || echo 0) + 1 ))
else
  attempts=1
fi
echo "$attempts" > "$attempts_file"

failures=""
skipped=""

# A part whose tools or packages are missing (e.g. a fresh worktree) cannot be
# checked; the owner is told instead of the agent being blocked.
for part in $(sort -u "$touched"); do
  commands="$root/.claude/hooks/parts/$part.sh"
  [ -f "$commands" ] && [ -d "$root/apps/$part" ] || continue

  reason=$(cd "$root/apps/$part" && . "$commands" && part_ready)
  if [ -n "$reason" ]; then
    skipped+="$part ($reason) "
  elif ! out=$(cd "$root/apps/$part" && . "$commands" && part_check 2>&1); then
    failures+="The checks failed in apps/$part:"$'\n'"$out"$'\n\n'
  fi
done

if [ -z "$failures" ]; then
  rm -f "$touched" "$attempts_file"
  if [ -n "$skipped" ]; then
    printf '{"systemMessage": %s}\n' "$(printf 'Project checks skipped: %s' "$skipped" | jq -Rs .)"
  fi
  exit 0
fi

if [ "$attempts" -gt "$max_attempts" ]; then
  rm -f "$attempts_file"
  printf '{"systemMessage": %s}\n' "$(printf 'The checks still fail after %d fix attempts; the agent stopped anyway. Run them by hand.' "$max_attempts" | jq -Rs .)"
  exit 0
fi

printf '%s' "$failures" | tail -c 6000 >&2
echo "Fix these before finishing (attempt $attempts of $max_attempts)." >&2
exit 2

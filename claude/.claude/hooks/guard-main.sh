#!/usr/bin/env bash
# PreToolUse hook (Bash): blocks a push straight to the main branch, so nothing
# reaches it by accident. Finished work gets there through a pull request, once
# the owner says so. It stops slips, not somebody determined to get around it.

main_branch="main"

input=$(cat)
command=$(printf '%s' "$input" | jq -r '.tool_input.command // empty')
dir=$(printf '%s' "$input" | jq -r '.cwd // empty')
case "$command" in *push*) ;; *) exit 0 ;; esac

branch=$(git -C "${dir:-.}" symbolic-ref --short HEAD 2>/dev/null)

block() {
  echo "Blocked: this would push straight to $main_branch. Push the feature's branch and open a pull request; merge it only after the owner clearly says so." >&2
  exit 2
}

set -f
while IFS= read -r part; do
  # A switch of branch earlier in the same command counts.
  if [[ "$part" =~ ^[[:space:]]*git[[:space:]]+(checkout|switch)[[:space:]]+((-b|-B|-c|-C)[[:space:]]+)?([^[:space:]-][^[:space:]]*) ]]; then
    branch="${BASH_REMATCH[4]}"
    continue
  fi
  [[ "$part" =~ ^[[:space:]]*([A-Za-z_]+=[^[:space:]]*[[:space:]]+)*git([[:space:]]+-[cC][[:space:]]+[^[:space:]]+)*[[:space:]]+push([[:space:]]+(.*))?$ ]] || continue

  names=()
  for word in $(printf '%s' "${BASH_REMATCH[4]}" | tr -d "\"'"); do
    case "$word" in
      --all | --mirror | --branches) block ;;
      -*) ;;
      *) names+=("$word") ;;
    esac
  done

  # The first name is the remote; without a second one, the current branch goes.
  targets=("${names[@]:1}")
  [ "${#targets[@]}" -gt 0 ] || targets=("HEAD")
  for target in "${targets[@]}"; do
    target="${target##*:}"
    target="${target#+}"
    target="${target#refs/heads/}"
    [ "$target" = "HEAD" ] || [ "$target" = "@" ] && target="$branch"
    [ "$target" = "$main_branch" ] && block
  done
done < <(printf '%s\n' "$command" | sed -E $'s/(&&|\\|\\||;|\\||&)/\\\n/g')
exit 0

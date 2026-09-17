#!/usr/bin/env bash
# @describe Pick a git worktree with fzf and print its path. The `gwt` zsh function cds into it.
# @arg query* Initial fzf query; a single match is picked without prompting

set -euo pipefail

worktrees() {
  git worktree list --porcelain | awk '
    function flush() {
      if (path != "") {
        n++
        paths[n] = path
        refs[n] = (ref == "" ? "-" : ref)
        if (length(path) > width) width = length(path)
      }
      path = ""; ref = ""
    }
    /^worktree / { flush(); path = substr($0, 10); next }
    /^branch /   { ref = substr($0, 8); sub(/^refs\/heads\//, "", ref); next }
    /^detached$/ { ref = "(detached)"; next }
    /^bare$/     { ref = "(bare)"; next }
    END {
      flush()
      fmt = "%s\t%-" width "s\t%s\n"
      for (i = 1; i <= n; i++) printf fmt, paths[i], paths[i], refs[i]
    }
  '
}

main() {
  command -v fzf >/dev/null 2>&1 || { echo "gwt: fzf is not installed" >&2; exit 1; }
  git rev-parse --git-common-dir >/dev/null 2>&1 \
    || { echo "gwt: not inside a git repository" >&2; exit 1; }

  local selected
  selected=$(worktrees | fzf \
    --delimiter=$'\t' \
    --with-nth='{2}  │  {3}' \
    --select-1 --exit-0 \
    --height=40% --reverse \
    --query="${argc_query[*]:-}" \
    --preview='git -C {1} log --oneline --decorate --color=always -15' \
    --preview-window=down,40%) || exit $?

  printf '%s\n' "${selected%%$'\t'*}"
}

eval "$(argc --argc-eval "$0" "$@")"

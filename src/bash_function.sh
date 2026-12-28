#!/usr/bin/env bash

copy_to_clipboard() {
  if command -v pbcopy >/dev/null; then
    pbcopy
  else
    echo 'No clipboard utility found' >&2
    return 1
  fi
}

git_commit_no_verify() {
  local commit_message="$1"

  git commit -m "$commit_message" --no-verify
}

git_clean() {
  git clean -d --interactive -x
}

git_staged_copy() {
  git diff --cached | copy_to_clipboard
}

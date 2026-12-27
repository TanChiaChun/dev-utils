#!/usr/bin/env bash

print_welcome_message() {
  cat <<"EOF"
__      __   _                     ___ _    _         ___ _             
\ \    / /__| |__ ___ _ __  ___   / __| |_ (_)__ _   / __| |_ _  _ _ _  
 \ \/\/ / -_) / _/ _ \ '  \/ -_) | (__| ' \| / _` | | (__| ' \ || | ' \ 
  \_/\_/\___|_\__\___/_|_|_\___|  \___|_||_|_\__,_|  \___|_||_\_,_|_||_|
EOF
}

run_zen_quotes() {
  local repo_path="$HOME/repo/dev-utils"

  uv run --project "$repo_path" "$repo_path/src/zen_quotes/main.py"
}

source_bash_alias() {
  if [[ -f "$HOME/repo/dev-utils/src/bash_alias.sh" ]]; then
    # shellcheck source=/dev/null
    source "$HOME/repo/dev-utils/src/bash_alias.sh"

    echo 'Sourced bash_alias'
  else
    echo 'bash_alias not sourced'
  fi
}

source_bash_completion() {
  # macOS
  if [[ -r '/opt/homebrew/etc/profile.d/bash_completion.sh' ]]; then
    # shellcheck source=/dev/null
    source '/opt/homebrew/etc/profile.d/bash_completion.sh'

    echo 'Sourced bash_completion'
  else
    echo 'bash_completion not sourced'
  fi
}

source_bash_function() {
  if [[ -f "$HOME/repo/dev-utils/src/bash_function.sh" ]]; then
    # shellcheck source=/dev/null
    source "$HOME/repo/dev-utils/src/bash_function.sh"

    echo 'Sourced bash_function'
  else
    echo 'bash_function not sourced'
  fi
}

source_git_hooks_ci() {
  if [[ -f './git-hooks/src/ci.sh' ]]; then
    # shellcheck source=/dev/null
    source './git-hooks/src/ci.sh'

    echo 'Sourced git-hooks ci'
  else
    echo 'git-hooks ci not sourced'
  fi
}

update_path() {
  local python_prefix
  if python_prefix=$(brew --prefix python 2>/dev/null); then
    PATH="$PATH:$python_prefix/libexec/bin"
  fi
  export PATH
}

main() {
  update_path
  PS1='\s-\v \w\$ ' # Update Bash prompt

  echo '##################################################'
  source_bash_function
  source_bash_alias
  source_git_hooks_ci

  source_bash_completion

  print_welcome_message
  echo ''
  run_zen_quotes
  echo '##################################################'
}

if [[ "$0" != *'bats-core'* ]]; then
  main
fi

setup() {
  load '../../src/chiachun_rc.sh'
}

@test "source_git_hooks_ci_sourced()" {
  run source_git_hooks_ci
  [ "$status" -eq 0 ]
  [[ "$output" =~ .+'Sourced git-hooks ci' ]]
}

@test "source_git_hooks_ci_not_sourced()" {
  cd "$BATS_TMPDIR"
  run source_git_hooks_ci
  cd "$OLDPWD"
  [ "$status" -eq 0 ]
  [ "$output" == 'git-hooks ci not sourced' ]
}

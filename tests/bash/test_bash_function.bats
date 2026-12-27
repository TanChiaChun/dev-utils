setup() {
  load '../../src/bash_function.sh'
}

@test "copy_to_clipboard_no_utility()" {
  command() {
    return 1
  }

  run --separate-stderr copy_to_clipboard
  [ "$status" -eq 1 ]
  [ "$output" == '' ]
  [ "$stderr" == 'No clipboard utility found' ]
}

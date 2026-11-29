#!/usr/bin/env bats
#
# Unit Tests — Package Structure
# Verifies required files are present and package is correctly configured.
#

load '../helpers/test_helper'

setup() {
  setup_test_env
}

teardown() {
  teardown_test_env
}

# Root config files
# ================

# Source
# ================

@test "src/ directory exists" {
  assert_dir_exists "${PROJECT_ROOT}/src"
}

@test "src/index.ts exists" {
  assert_file_exists "${PROJECT_ROOT}/src/index.ts"
}

# package.json
# ================

@test "package.json includes dist/ in files[]" {
  run grep -q '"dist"' "${PROJECT_ROOT}/package.json"
  [ "$status" -eq 0 ]
}

@test "package.json includes src/ in files[]" {
  run grep -q '"src"' "${PROJECT_ROOT}/package.json"
  [ "$status" -eq 0 ]
}

@test "package.json has publishConfig access public" {
  run grep -q '"access": "public"' "${PROJECT_ROOT}/package.json"
  [ "$status" -eq 0 ]
}

@test "yarn.lock does not exist" {
  run test -f "${PROJECT_ROOT}/yarn.lock"
  [ "$status" -ne 0 ]
}

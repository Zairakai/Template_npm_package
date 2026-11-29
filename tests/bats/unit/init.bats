#!/usr/bin/env bats
#
# Unit Tests — scripts/init.sh
# Runs the script on a copy of the template, without Docker (INIT_INSTALL=0).
#

load '../helpers/test_helper'

setup() {
  setup_test_env
  WORK="$(mktemp -d)"
  rsync -a --exclude .git --exclude node_modules "${PROJECT_ROOT}/" "${WORK}/"
}

teardown() {
  rm -rf "${WORK}"
  teardown_test_env
}

# The two lines that the governance stub of js-dev-tools leaves to fill.
write_security_stub() {
  local desk="TODO: add your project service desk email"
  local scope="TODO: describe what this package interacts with"

  {
    echo "| **GitLab Issues** | Non-sensitive issues. | [Open Issue][issues] |"
    echo "| **Service Desk** | Preferred channel. | \`${desk}\` |"
    echo "| **Email** | Other contact. | \`security@example.org\` |"
    echo
    echo "<!-- ${scope} (filesystem, network, shell, etc.) -->"
  } > "${WORK}/SECURITY.md"
}

@test "init.sh replaces every placeholder" {
  cd "${WORK}"
  PACKAGE_SLUG=my-feature PACKAGE_DESCRIPTION="Does X" INIT_INSTALL=0 \
    SERVICE_DESK_TOKEN="contact+my-feature@incoming.gitlab.com" \
    run bash scripts/init.sh
  [ "$status" -eq 0 ]

  run grep -rIn '{{[A-Z_]*}}' . --exclude-dir=.git
  [ "$status" -ne 0 ]
  assert_file_contains package.json '"name": "@zairakai/my-feature"'
  assert_file_contains README.md '# @zairakai/my-feature'
  run grep -q 'template:start' README.md
  [ "$status" -ne 0 ]
  assert_file_contains package.json 'contact+my-feature@incoming.gitlab.com'
}

@test "init.sh removes the email field when no Service Desk is given" {
  cd "${WORK}"
  PACKAGE_SLUG=my-feature PACKAGE_DESCRIPTION="Does X" INIT_INSTALL=0 \
    run bash scripts/init.sh
  [ "$status" -eq 0 ]

  run grep -q '"email"' package.json
  [ "$status" -ne 0 ]
}

@test "init.sh fills the TODO lines of the published SECURITY.md" {
  write_security_stub
  cd "${WORK}"
  PACKAGE_SLUG=my-feature PACKAGE_DESCRIPTION="Does X" INIT_INSTALL=0 \
    SERVICE_DESK_TOKEN="contact+my-feature@incoming.gitlab.com" \
    run bash scripts/init.sh
  [ "$status" -eq 0 ]

  run grep -q 'TODO' SECURITY.md
  [ "$status" -ne 0 ]
  assert_file_contains SECURITY.md 'contact+my-feature@incoming.gitlab.com'
  assert_file_contains SECURITY.md '`@zairakai/my-feature`: Does X'
}

@test "init.sh removes the Service Desk row when none is given" {
  write_security_stub
  cd "${WORK}"
  PACKAGE_SLUG=my-feature PACKAGE_DESCRIPTION="Does X" INIT_INSTALL=0 \
    run bash scripts/init.sh
  [ "$status" -eq 0 ]

  run grep -q 'Service Desk' SECURITY.md
  [ "$status" -ne 0 ]
}

@test "init.sh removes itself and the tests of the template" {
  cd "${WORK}"
  PACKAGE_SLUG=my-feature PACKAGE_DESCRIPTION="Does X" INIT_INSTALL=0 \
    run bash scripts/init.sh
  [ "$status" -eq 0 ]
  [ ! -e scripts ]
  [ ! -e tests ]
}

@test "init.sh refuses a slug that is not kebab-case" {
  cd "${WORK}"
  PACKAGE_SLUG=MyFeature PACKAGE_DESCRIPTION="Does X" INIT_INSTALL=0 \
    run bash scripts/init.sh
  [ "$status" -ne 0 ]
}

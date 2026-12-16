#!/usr/bin/env bats

setup() {
  GENERATE="$BATS_TEST_DIRNAME/../scripts/generate.sh"
  ROOT="$BATS_TEST_DIRNAME/.."
  cd "$BATS_TEST_TMPDIR"
}

@test "includes core and only the selected language" {
  run "$GENERATE" --lang go
  [ "$status" -eq 0 ]
  grep -q '^# Engineering Guidelines' AGENTS.md
  grep -q '^## Go$' AGENTS.md
  ! grep -q '^## Ruby$' AGENTS.md
  ! grep -q '^## Terraform$' AGENTS.md
}

@test "combines multiple languages in the order given" {
  run "$GENERATE" --lang terraform,go
  [ "$status" -eq 0 ]
  [ "$(grep -n '^## Terraform$' AGENTS.md | cut -d: -f1)" -lt "$(grep -n '^## Go$' AGENTS.md | cut -d: -f1)" ]
}

@test "terraform output keeps the execution boundaries" {
  "$GENERATE" --lang terraform
  grep -q '^### Execution Boundaries' AGENTS.md
  grep -q 'must never execute `terraform apply` or `terraform destroy`' AGENTS.md
}

@test "every language file generates without loss of its content" {
  for file in "$ROOT"/languages/*.md; do
    lang="$(basename "$file" .md)"
    "$GENERATE" --lang "$lang" --output "$lang.out"
    grep -vxF '' "$file" | while IFS= read -r line; do
      grep -qxF -- "$line" "$lang.out"
    done
  done
}

@test "writes to a custom output path" {
  run "$GENERATE" --lang go --output custom.md
  [ "$status" -eq 0 ]
  [ -f custom.md ]
  [ ! -f AGENTS.md ]
}

@test "header names the source and says not to edit" {
  "$GENERATE" --lang go
  head -1 AGENTS.md | grep -qF 'https://github.com/devopsmitch/engineering-standards'
  head -1 AGENTS.md | grep -q 'Do not edit'
}

@test "rejects an unknown language" {
  run "$GENERATE" --lang cobol
  [ "$status" -eq 2 ]
  [[ "$output" == *"unknown language"* ]]
  [ ! -f AGENTS.md ]
}

@test "rejects path traversal in language names" {
  for bad in '../core' '../../etc/passwd' 'go/../ruby' '/etc/passwd' '' 'go,'; do
    run "$GENERATE" --lang "$bad"
    [ "$status" -ne 0 ]
    [ ! -f AGENTS.md ]
  done
}

@test "requires --lang" {
  run "$GENERATE"
  [ "$status" -eq 2 ]
  [[ "$output" == *"--lang is required"* ]]
}

@test "rejects unknown arguments and missing values" {
  run "$GENERATE" --bogus
  [ "$status" -eq 2 ]
  run "$GENERATE" --lang
  [ "$status" -eq 2 ]
  run "$GENERATE" --lang go --output
  [ "$status" -eq 2 ]
}

@test "--check passes when up to date" {
  "$GENERATE" --lang go
  run "$GENERATE" --lang go --check
  [ "$status" -eq 0 ]
}

@test "--check fails when the file was edited" {
  "$GENERATE" --lang go
  echo "local edit" >>AGENTS.md
  run "$GENERATE" --lang go --check
  [ "$status" -eq 1 ]
  [[ "$output" == *"out of date"* ]]
}

@test "--check fails when languages differ" {
  "$GENERATE" --lang go
  run "$GENERATE" --lang go,ruby --check
  [ "$status" -eq 1 ]
}

@test "--check fails when the target is missing and does not create it" {
  run "$GENERATE" --lang go --check
  [ "$status" -eq 2 ]
  [ ! -f AGENTS.md ]
}

@test "--check does not modify the target" {
  "$GENERATE" --lang go
  echo "local edit" >>AGENTS.md
  before="$(cat AGENTS.md)"
  run "$GENERATE" --lang go --check
  [ "$(cat AGENTS.md)" = "$before" ]
}

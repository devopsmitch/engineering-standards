#!/usr/bin/env bash
# Assembles a project AGENTS.md from core.md and the selected languages/*.md files.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source_url="https://github.com/devopsmitch/engineering-standards"

usage() {
  cat <<U
Usage: generate.sh --lang <name>[,<name>...] [--output <file>] [--check]

Languages: $(available_languages | paste -sd, -)

  --lang    Comma-separated languages to include (required)
  --output  Target file (default: AGENTS.md)
  --check   Do not write; exit 1 if the target differs from the generated content
U
}

available_languages() {
  local file
  for file in "$root"/languages/*.md; do
    basename "$file" .md
  done
}

source_version() {
  git -C "$root" describe --tags --abbrev=0 2>/dev/null || echo untagged
}

die() {
  echo "generate.sh: $*" >&2
  exit 2
}

render() {
  local lang
  printf '<!-- Generated from %s (%s). Do not edit; regenerate with scripts/generate.sh from that repository. -->\n\n' "$source_url" "$(source_version)"
  cat "$root/core.md"
  for lang in "${languages[@]}"; do
    printf '\n'
    cat "$root/languages/$lang.md"
  done
}

languages=()
output="AGENTS.md"
check=false

while [[ $# -gt 0 ]]; do
  case "$1" in
    --lang)
      [[ $# -ge 2 ]] || die "--lang requires a value"
      [[ "$2" != *, ]] || die "--lang must not end with a comma"
      IFS=',' read -r -a languages <<<"$2"
      shift 2
      ;;
    --output)
      [[ $# -ge 2 ]] || die "--output requires a value"
      output="$2"
      shift 2
      ;;
    --check)
      check=true
      shift
      ;;
    -h | --help)
      usage
      exit 0
      ;;
    *)
      usage >&2
      die "unknown argument: $1"
      ;;
  esac
done

[[ ${#languages[@]} -gt 0 ]] || { usage >&2; die "--lang is required"; }

# Allow-list match against known files so input can never form a path.
known="$(available_languages)"
for lang in "${languages[@]}"; do
  grep -qxF -- "$lang" <<<"$known" || die "unknown language: '$lang' (available: $(paste -sd, - <<<"$known"))"
done

if $check; then
  [[ -f "$output" ]] || die "$output does not exist"
  if render | diff -u "$output" - >/dev/null; then
    exit 0
  fi
  echo "generate.sh: $output is out of date" >&2
  exit 1
fi

tmp="$(mktemp "${output}.XXXXXX")"
trap 'rm -f "$tmp"' EXIT
render >"$tmp"
mv "$tmp" "$output"
trap - EXIT

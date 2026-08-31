#!/usr/bin/env bash
set -euo pipefail

for component in aur-necromancer devpkgcheck; do
  if [[ ! -x "${component}/check.sh" ]]; then
    printf 'Missing initialized submodule: %s\n' "${component}" >&2
    printf 'Run: git submodule update --init --recursive\n' >&2
    exit 1
  fi
done

(
  cd aur-necromancer
  ./check.sh
)

(
  cd devpkgcheck
  ./check.sh
)

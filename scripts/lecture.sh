#!/usr/bin/env bash
# Runs one lecture program: bash scripts/lecture.sh hello_world

set -euo pipefail
# shellcheck source=scripts/config.sh
source "$(dirname "$0")/config.sh"

name=${1:?usage: bash scripts/lecture.sh hello_world|even_or_odd|basics}

if [ ! -x "$RATTLE_SRC/rattle/build/rattle" ]; then
  echo "error: there is no compiler yet. Run: make build-bg" >&2
  exit 1
fi

cd "$PLAYGROUND_ROOT/starter"
bazel run --define checked=off "//lectures/$name"

#!/usr/bin/env sh
# The local gate: zci reproduces this repository's pull_request workflows.
#
# Sources the canonical zuraffa_ci engine contract (scripts/zci_engine.sh) and
# guards the pin ZURAFFA_CI_VERSION -- default ^1.5.7, matching the workspace
# constraint in pubspec.yaml -- before invoking the gate. The guard activates a
# satisfying engine instead of running a stranger, so the local gate cannot
# silently run below the declared CI version.
set -eu

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
PATH="${PUB_CACHE:-$HOME/.pub-cache}/bin:$PATH"
export PATH
: "${ZURAFFA_CI_VERSION:=^1.5.7}"
export ZURAFFA_CI_VERSION

. "$ROOT_DIR/scripts/zci_engine.sh"
zci_engine_guard || exit 2
cd "$ROOT_DIR"
exec dart pub global run zuraffa_ci:local_ci --repo "$ROOT_DIR" "$@"

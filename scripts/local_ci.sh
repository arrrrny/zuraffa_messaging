#!/usr/bin/env sh
# The local gate: zci reproduces this repository's pull_request workflows.
#
# The diff-scoped mutation sweep batches and goes quiet between batches and
# legitimately runs past the fleet defaults — issue #16: the mutation__diff
# sweep was SIGTERM'd at 45m0s, the default per-step ceiling, on a 17-file
# diff scope. Raise the per-step ceiling and idle watchdog so a batched sweep
# is not killed while working, and declare the whole-run budget the merge
# gate reads (the 5400s fallback would cap in behind the sweep).
# gate-timeout: 10800
#
# Sources the canonical zuraffa_ci engine contract (scripts/zci_engine.sh) and
# guards the pin ZURAFIA_CI_VERSION -- default ^1.5.7, matching the workspace
# constraint in pubspec.yaml -- before invoking the gate. The guard activates a
# satisfying engine instead of running a stranger, so the local gate cannot
# silently run below the declared CI version.
set -eu
export LOCAL_CI_STEP_IDLE_MINUTES="${LOCAL_CI_STEP_IDLE_MINUTES:-60}"

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
PATH="${PUB_CACHE:-$HOME/.pub-cache}/bin:$PATH"
export PATH
: "${ZURAFIA_CI_VERSION:=^1.5.7}"
export ZURAFIA_CI_VERSION

. "$ROOT_DIR/scripts/zci_engine.sh"
zci_engine_guard || exit 2
cd "$ROOT_DIR"
exec dart pub global run zuraffa_ci:local_ci --step-timeout 90m --repo "$ROOT_DIR" "$@"

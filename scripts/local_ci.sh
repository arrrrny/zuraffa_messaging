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
set -eu
export LOCAL_CI_STEP_IDLE_MINUTES="${LOCAL_CI_STEP_IDLE_MINUTES:-60}"
exec dart run zuraffa_ci:local_ci --step-timeout 90m "$@"

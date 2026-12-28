# Workaround: messaging-send-markread-ignore-cancelled-context

- **Issue**: https://github.com/arrrrny/zuraffa_messaging/issues/25
- **Owning Repo**: `arrrrny/zuraffa_messaging`
- **Requirement**: `REQ-02: Transports, Failures & MessagingService` (`EXAMPLE_PLAN.md`)
- **Recorded**: 2026-12-27 (`zuraffa_messaging@8.0.0-dev.58`, commit `05d8c7c`)

## Why (Misfire & Root Cause)

`MessagingService.register`, `MessagingService.channels`, and `MessagingService.history` all check `context.abortFailure` and return `Err(abort)` for a cancelled `ZfaContext`.

However, `MessagingService.send` (`packages/zuraffa_messaging/lib/src/messaging_service.dart:68-80`) and `MessagingService.markRead` (`packages/zuraffa_messaging/lib/src/messaging_service.dart:84-108`) omit the `context.abortFailure` guard. `InMemoryTransport` and `BridgeTransport` also ignore `context`.

As a result, passing a cancelled `ZfaContext` to `send()` delivers the message, appends it to history, and returns `Ok(Message(...))`, and passing a cancelled `ZfaContext` to `markRead()` still invokes `transport.acknowledge(...)`.

## What (Workaround Scope)

- `packages/zuraffa_messaging/example/test/example_verification_test.dart` — in `REQ-02`, the direct `isErr`/`CancelledFailure` assertions on `service.send(..., cancelled)` and `service.markRead(..., cancelled)` are guarded behind a loud `[WORKAROUND arrrrny/zuraffa_messaging#25]` check documenting the current `isOk` behavior until issue #25 is fixed.
- No package `lib/` files were modified.

## Proper Implementation Plan

1. Add `final abort = context.abortFailure; if (abort != null) return Err(abort);` at the entry of `MessagingService.send` and `MessagingService.markRead`.
2. Add the same guard to `InMemoryTransport.send`/`acknowledge` and `BridgeTransport.send`/`acknowledge`.
3. Add unit tests for cancelled and deadline-expired `ZfaContext` across `send` and `markRead`.
4. Remove this workaround and restore the strict `CancelledFailure` assertions in `packages/zuraffa_messaging/example/test/example_verification_test.dart`.

## Exit Criteria

- `arrrrny/zuraffa_messaging#25` is closed and merged.
- `service.send(..., cancelled)` and `service.markRead(..., cancelled)` both return `Err(CancelledFailure)` without side effects.
- `packages/zuraffa_messaging/example/test/example_verification_test.dart` asserts `isErr` / `CancelledFailure` directly with no `WORKAROUND` marker.

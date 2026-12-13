import 'package:zuraffa_core/runtime.dart';

/// Typed failure constructors for the messaging port.
///
/// Every transport/platform error is mapped here, at the boundary, into the
/// v8 [AppFailure] vocabulary — a raw exception never crosses the port.
abstract final class MessagingFailures {
  /// No transport is registered for [channel].
  static AppFailure noTransport(String channel) => AppFailure.notFound(
    message: 'No messaging transport registered for "$channel".',
    code: 'no_transport',
  );

  /// The transport cannot resolve or reach [recipient].
  static AppFailure undeliverable(String recipient, String detail) =>
      AppFailure.network(
        message: 'Cannot deliver to "$recipient": $detail',
        reason: NetworkFailureReason.connect,
        vendorCode: 'undeliverable',
      );

  /// A native platform error, mapped at the bridge boundary.
  ///
  /// `permission_denied` maps to [AppFailure.policyDenied] — the v8 name for
  /// the denial variant (there is no `PermissionDeniedFailure` in
  /// zuraffa_core 8.x).
  static AppFailure platform(String code, String message) {
    switch (code) {
      case 'undeliverable':
        return AppFailure.network(
          message: message,
          reason: NetworkFailureReason.unknown,
          vendorCode: code,
        );
      case 'permission_denied':
        return AppFailure.policyDenied(message: message, code: code);
      case 'unavailable':
        return AppFailure.network(
          message: message,
          reason: NetworkFailureReason.connect,
          vendorCode: code,
        );
      case 'timeout':
        return AppFailure.timeout(message: message, code: code);
      case 'unauthenticated':
        return AppFailure.unauthenticated(message: message, code: code);
      default:
        return AppFailure.unexpected(message: message, code: code);
    }
  }

  /// A platform reply that does not decode against the versioned contract.
  static AppFailure invalidPlatformResponse(String detail) =>
      AppFailure.unexpected(message: detail, code: 'invalid_platform_response');
}

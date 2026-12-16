import 'package:zuraffa_messaging_platform_interface/zuraffa_messaging_platform_interface.dart';

/// The host-side seam over the real platform channel: a Flutter app
/// implements this thin adapter with a `MethodChannel` bound to
/// [MessagingChannelContract.channelName] and injects it into a
/// `BridgeTransport` — the messaging package itself stays pure Dart.
///
/// The bridge is generic on purpose: methods, argument keys, record
/// shapes, and error codes are declared by
/// [MessagingChannelContract], versioned, and shared by the android,
/// ios, and macos platform packages.
abstract class MessagingBridge {
  /// Invokes [method] with [arguments]; returns the platform reply.
  ///
  /// Native failures arrive as [MessagingBridgeException] — the host
  /// adapter maps the platform error (`PlatformException` on Android,
  /// `FlutterError` on Apple platforms) onto the declared error codes.
  Future<Object?> invoke(String method, Object? arguments);
}

/// A [MessagingBridge] over the federated platform contract: it forwards to
/// whichever [ZuraffaMessagingPlatform] implementation is registered
/// (`registerWith()` from the endorsed android/ios/macos package, or a fake
/// in a test) and maps the platform failure onto the bridge vocabulary.
///
/// Inject it into a `BridgeTransport` to talk to the native store:
///
/// ```dart
/// final transport = BridgeTransport('sms', const PlatformMessagingBridge());
/// ```
class PlatformMessagingBridge implements MessagingBridge {
  const PlatformMessagingBridge();

  @override
  Future<Object?> invoke(String method, Object? arguments) async {
    try {
      return await ZuraffaMessagingPlatform.instance.invoke(method, arguments);
    } on ZuraffaMessagingPlatformFailure catch (failure) {
      throw MessagingBridgeException(failure.code, failure.message);
    }
  }
}

/// A native failure crossing the bridge: [code] is one of
/// [MessagingChannelContract.errorCodes], [message] carries the
/// native detail verbatim.
class MessagingBridgeException implements Exception {
  final String code;
  final String message;

  const MessagingBridgeException(this.code, this.message);

  @override
  String toString() => 'MessagingBridgeException($code): $message';
}

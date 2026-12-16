import 'package:flutter/services.dart';
import 'package:zuraffa_messaging_platform_interface/zuraffa_messaging_platform_interface.dart';

/// The Android implementation of the messaging platform contract: it serves
/// the native `ZuraffaMessagingPlugin` over the shared method channel and
/// maps native failures onto the typed platform failure.
final class ZuraffaMessagingAndroid extends ZuraffaMessagingPlatform {
  /// Binds this implementation as the platform instance.
  ///
  /// Flutter calls it automatically through the pubspec's `dartPluginClass`.
  static void registerWith() {
    ZuraffaMessagingPlatform.instance = ZuraffaMessagingAndroid();
  }

  @override
  Future<Object?> invoke(String method, Object? arguments) async {
    try {
      return await _channel.invokeMethod<Object?>(method, arguments);
    } on PlatformException catch (error, stackTrace) {
      Error.throwWithStackTrace(
        ZuraffaMessagingPlatformFailure(
          code: error.code,
          message: error.message ?? error.code,
          cause: error,
          stackTrace: stackTrace,
        ),
        stackTrace,
      );
    } on Object catch (error, stackTrace) {
      Error.throwWithStackTrace(
        ZuraffaMessagingPlatformFailureMapper.map(error, stackTrace),
        stackTrace,
      );
    }
  }

  static final MethodChannel _channel = MethodChannel(
    MessagingChannelContract.shared.channelName,
  );
}

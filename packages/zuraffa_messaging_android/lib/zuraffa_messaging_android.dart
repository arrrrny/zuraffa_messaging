/// The Android conformance kit: pins the platform identifier the
/// package ships and the shared channel contract its native plugin
/// implements — the diff-check anchor host apps run their wired
/// channel against (spec 002-platform-transports).
library;

import 'package:zuraffa_messaging_platform_interface/zuraffa_messaging_platform_interface.dart';

export 'src/zuraffa_messaging_android_platform.dart';

/// The Android pinning of `MessagingChannelContract.shared`.
class AndroidMessagingContract {
  /// The hosted-matrix platform identifier.
  final String platform = 'android';

  /// The shared contract the native plugin serves verbatim.
  final MessagingChannelContract contract = MessagingChannelContract.shared;

  /// The native plugin type name the package ships.
  final String nativePlugin = 'ZuraffaMessagingPlugin';

  const AndroidMessagingContract();
}

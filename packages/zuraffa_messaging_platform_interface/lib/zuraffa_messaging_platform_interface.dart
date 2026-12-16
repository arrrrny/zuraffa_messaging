/// The platform contract of the zuraffa_messaging federated plugin.
///
/// App-facing code and every native implementation share this package: the
/// versioned [MessagingChannelContract] and the token-verified
/// [ZuraffaMessagingPlatform] seam.
library;

export 'src/messaging_channel_contract.dart';
export 'src/zuraffa_messaging_platform.dart';

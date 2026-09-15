/// The versioned platform-channel contract shared by the android, ios,
/// and macos platform packages: one channel name, one method table,
/// one record shape, one error-code set, one id grammar.
///
/// Wire drift is a breaking change requiring a major [contractVersion]
/// bump — never a silent remap.
class MessagingChannelContract {
  /// The method-channel name every platform plugin serves.
  final String channelName;

  /// The method table the native plugins implement.
  final List<String> methods;

  /// The error codes a bridge failure may carry.
  final List<String> errorCodes;

  /// The keys of the persisted record map a `send` reply carries.
  final List<String> recordFields;

  /// The id grammar the native store owns, e.g.
  /// `msg-<channel>-<n>` (per store, per channel, from 0).
  final String idGrammar;

  /// The contract version — wire drift bumps the major.
  final String contractVersion;

  const MessagingChannelContract({
    required this.channelName,
    required this.methods,
    required this.errorCodes,
    required this.recordFields,
    required this.idGrammar,
    required this.contractVersion,
  });

  /// The messaging contract every platform package pins.
  static const MessagingChannelContract shared = MessagingChannelContract(
    channelName: 'plugins.zuraffa.dev/messaging',
    methods: ['send', 'acknowledge', 'blockRecipient', 'sent', 'reset'],
    errorCodes: ['undeliverable'],
    recordFields: [
      'id',
      'senderId',
      'recipientId',
      'subject',
      'body',
      'sentAt',
      'state',
    ],
    idGrammar: 'msg-<channel>-<n>',
    contractVersion: '1.0.0',
  );

  /// The `send` argument keys — every outbound field crosses the
  /// bridge, metadata as an (possibly empty) map.
  static const List<String> sendArgumentKeys = [
    'channel',
    'senderId',
    'recipientId',
    'subject',
    'body',
    'metadata',
  ];
}

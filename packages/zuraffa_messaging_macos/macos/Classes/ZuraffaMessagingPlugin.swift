#if os(macOS)
import FlutterMacOS
#else
import Flutter
#endif

/// The versioned platform-channel contract the Apple plugins serve —
/// the Swift twin of the Dart `MessagingChannelContract` (spec
/// 002-platform-transports). Wire drift is a breaking change requiring
/// a major contractVersion bump.
public enum ZuraffaMessagingContract {
  public static let channelName = "plugins.zuraffa.dev/messaging"
  public static let errorUndeliverable = "undeliverable"
  public static let idGrammar = "msg-<channel>-<n>"
  public static let contractVersion = "1.0.0"
  public static let methods = ["send", "acknowledge", "blockRecipient", "sent", "reset"]
  public static let recordFields = [
    "id", "senderId", "recipientId", "subject", "body", "sentAt", "state",
  ]
}

/// The UserDefaults-backed messaging store: the deterministic
/// per-channel `msg-<channel>-<n>` id sequence, blocked-recipient
/// scripting, the ordered send log, and acknowledgment recording — the
/// native twin of the pure-Dart `InMemoryTransport` semantics.
final class ZuraffaMessagingStore {
  private let defaults: UserDefaults
  private let messagesKey = "zuraffa_messaging.messages"
  private let blockedKey = "zuraffa_messaging.blocked"
  private let acknowledgmentsKey = "zuraffa_messaging.acknowledgments"

  init(defaults: UserDefaults) {
    self.defaults = defaults
  }

  func send(
    channel: String,
    senderId: String,
    recipientId: String,
    subject: String,
    body: String,
    metadata: [String: Any]?
  ) throws -> [String: Any] {
    if blockedRecipients().contains(recipientId) {
      throw ZuraffaMessagingUndeliverable(
        recipient: recipientId,
        detail: "recipient is blocked on this transport"
      )
    }
    let messages = readMessages()
    let sequence = sequenceFor(channel: channel, messages: messages)
    let record: [String: Any] = [
      "id": "msg-\(channel)-\(sequence)",
      "senderId": senderId,
      "recipientId": recipientId,
      "subject": subject,
      "body": body,
      "sentAt": Int(Date().timeIntervalSince1970 * 1000),
      "state": "sent",
    ]
    messages.append(record)
    writeMessages(messages)
    return record
  }

  func acknowledge(_ messageId: String) -> Bool {
    var log = readAcknowledgments()
    log.append(messageId)
    defaults.set(log, forKey: acknowledgmentsKey)
    return true
  }

  func blockRecipient(_ recipient: String) {
    var blocked = blockedRecipients()
    blocked.insert(recipient)
    defaults.set(Array(blocked), forKey: blockedKey)
  }

  func sent() -> [[String: Any]] {
    readMessages()
  }

  func reset() {
    defaults.removeObject(forKey: messagesKey)
    defaults.removeObject(forKey: blockedKey)
    defaults.removeObject(forKey: acknowledgmentsKey)
  }

  private func sequenceFor(channel: String, messages: [[String: Any]]) -> Int {
    var highest = -1
    let prefix = "msg-\(channel)-"
    for message in messages {
      guard let id = message["id"] as? String, id.hasPrefix(prefix),
        let tail = Int(id.dropFirst(prefix.count))
      else { continue }
      highest = max(highest, tail)
    }
    return highest + 1
  }

  private func blockedRecipients() -> Set<String> {
    Set(defaults.stringArray(forKey: blockedKey) ?? [])
  }

  private func readMessages() -> [[String: Any]] {
    defaults.array(forKey: messagesKey) as? [[String: Any]] ?? []
  }

  private func writeMessages(_ messages: [[String: Any]]) {
    defaults.set(messages, forKey: messagesKey)
  }
}

/// Raised when the recipient is blocked on this store; the plugin maps
/// it onto the `undeliverable` error code.
struct ZuraffaMessagingUndeliverable: Error {
  let recipient: String
  let detail: String
}

/// The Flutter plugin: serves `ZuraffaMessagingContract.channelName`
/// with the declared method table, mapping blocked recipients onto the
/// `undeliverable` error code.
public class ZuraffaMessagingPlugin: NSObject, FlutterPlugin {
  private let store: ZuraffaMessagingStore

  init(store: ZuraffaMessagingStore) {
    self.store = store
  }

  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(
      name: ZuraffaMessagingContract.channelName,
      binaryMessenger: registrar.messenger
    )
    let instance = ZuraffaMessagingPlugin(
      store: ZuraffaMessagingStore(defaults: .standard)
    )
    channel.setMethodCallHandler(instance.handle)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    let arguments = call.arguments as? [String: Any] ?? [:]
    switch call.method {
    case "send":
      do {
        let record = try store.send(
          channel: arguments["channel"] as? String ?? "",
          senderId: arguments["senderId"] as? String ?? "",
          recipientId: arguments["recipientId"] as? String ?? "",
          subject: arguments["subject"] as? String ?? "",
          body: arguments["body"] as? String ?? "",
          metadata: arguments["metadata"] as? [String: Any]
        )
        result(record)
      } catch let error as ZuraffaMessagingUndeliverable {
        result(FlutterError(
          code: ZuraffaMessagingContract.errorUndeliverable,
          message: "Cannot deliver to \"\(error.recipient)\": \(error.detail)",
          details: nil
        ))
      } catch {
        result(FlutterError(code: "store_failure", message: "\(error)", details: nil))
      }
    case "acknowledge":
      result(store.acknowledge(arguments["messageId"] as? String ?? ""))
    case "blockRecipient":
      store.blockRecipient(arguments["recipient"] as? String ?? "")
      result(nil)
    case "sent":
      result(store.sent())
    case "reset":
      store.reset()
      result(nil)
    default:
      result(FlutterMethodNotImplemented)
    }
  }
}

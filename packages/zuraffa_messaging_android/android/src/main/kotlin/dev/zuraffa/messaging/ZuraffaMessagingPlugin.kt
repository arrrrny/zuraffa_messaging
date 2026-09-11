package dev.zuraffa.messaging

import android.content.Context
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result
import org.json.JSONArray
import org.json.JSONObject

/**
 * The versioned platform-channel contract the android plugin serves —
 * the Kotlin twin of the Dart `MessagingChannelContract` (spec
 * 002-platform-transports). Wire drift is a breaking change requiring
 * a major contractVersion bump.
 */
object ZuraffaMessagingContract {
    const val CHANNEL_NAME = "plugins.zuraffa.dev/messaging"
    const val ERROR_UNDELIVERABLE = "undeliverable"
    const val ID_GRAMMAR = "msg-<channel>-<n>"
    const val CONTRACT_VERSION = "1.0.0"
    val METHODS = listOf("send", "acknowledge", "blockRecipient", "sent", "reset")
    val RECORD_FIELDS = listOf("id", "senderId", "recipientId", "subject", "body", "sentAt", "state")
}

/** Raised when the recipient is blocked on this store. */
class MessagingUndeliverable(val recipient: String, detail: String) :
    Exception("Cannot deliver to \"$recipient\": $detail")

/**
 * The SharedPreferences-backed messaging store: the deterministic
 * per-channel `msg-<channel>-<n>` id sequence, blocked-recipient
 * scripting, the ordered send log, and acknowledgment recording — the
 * native twin of the pure-Dart `InMemoryTransport` semantics.
 */
class ZuraffaMessagingStore(context: Context) {
    private val prefs = context.getSharedPreferences("zuraffa_messaging", Context.MODE_PRIVATE)

    @Synchronized
    fun send(
        channel: String,
        senderId: String,
        recipientId: String,
        subject: String,
        body: String,
        metadata: JSONObject?
    ): JSONObject {
        if (blockedRecipients().contains(recipientId)) {
            throw MessagingUndeliverable(recipientId, "recipient is blocked on this transport")
        }
        val messages = readMessages()
        val sequence = sequenceFor(channel, messages)
        val record = JSONObject()
            .put("id", "msg-$channel-$sequence")
            .put("senderId", senderId)
            .put("recipientId", recipientId)
            .put("subject", subject)
            .put("body", body)
            .put("sentAt", System.currentTimeMillis())
            .put("state", "sent")
        messages.put(record)
        writeMessages(messages)
        return record
    }

    @Synchronized
    fun acknowledge(messageId: String): Boolean {
        val log = readAcknowledgments()
        log.put(messageId)
        writeAcknowledgments(log)
        return true
    }

    @Synchronized
    fun blockRecipient(recipient: String) {
        val blocked = blockedRecipients()
        blocked.add(recipient)
        prefs.edit().putStringSet("blocked", blocked).apply()
    }

    @Synchronized
    fun sent(): JSONArray = readMessages()

    @Synchronized
    fun reset() {
        prefs.edit().remove("messages").remove("blocked").remove("acknowledgments").apply()
    }

    private fun sequenceFor(channel: String, messages: JSONArray): Int {
        var highest = -1
        val prefix = "msg-$channel-"
        for (i in 0 until messages.length()) {
            val id = messages.getJSONObject(i).getString("id")
            if (id.startsWith(prefix)) {
                val tail = id.substring(prefix.length).toIntOrNull()
                if (tail != null && tail > highest) highest = tail
            }
        }
        return highest + 1
    }

    private fun blockedRecipients(): MutableSet<String> =
        (prefs.getStringSet("blocked", emptySet()) ?: emptySet()).toMutableSet()

    private fun readMessages(): JSONArray =
        JSONArray(prefs.getString("messages", "[]") ?: "[]")

    private fun writeMessages(messages: JSONArray) {
        prefs.edit().putString("messages", messages.toString()).apply()
    }

    private fun readAcknowledgments(): JSONArray =
        JSONArray(prefs.getString("acknowledgments", "[]") ?: "[]")

    private fun writeAcknowledgments(log: JSONArray) {
        prefs.edit().putString("acknowledgments", log.toString()).apply()
    }
}

/**
 * The Flutter plugin: serves [ZuraffaMessagingContract.CHANNEL_NAME]
 * with the declared method table, mapping blocked recipients onto the
 * `undeliverable` error code. Hosts register it with
 * [register] from their Flutter engine binding (or a generated plugin
 * registrant).
 */
class ZuraffaMessagingPlugin(private val store: ZuraffaMessagingStore) : MethodCallHandler {
    fun handle(call: MethodCall, result: Result) {
        try {
            when (call.method) {
                "send" -> result.success(
                    store.send(
                        channel = call.argument<String>("channel") ?: "",
                        senderId = call.argument<String>("senderId") ?: "",
                        recipientId = call.argument<String>("recipientId") ?: "",
                        subject = call.argument<String>("subject") ?: "",
                        body = call.argument<String>("body") ?: "",
                        metadata = call.argument<JSONObject>("metadata"),
                    )
                )
                "acknowledge" -> result.success(store.acknowledge(call.argument<String>("messageId") ?: ""))
                "blockRecipient" -> {
                    store.blockRecipient(call.argument<String>("recipient") ?: "")
                    result.success(null)
                }
                "sent" -> result.success(store.sent())
                "reset" -> {
                    store.reset()
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        } catch (e: MessagingUndeliverable) {
            result.error(ZuraffaMessagingContract.ERROR_UNDELIVERABLE, e.message, null)
        }
    }

    override fun onMethodCall(call: MethodCall, result: Result) = handle(call, result)

    companion object {
        /** Registers the plugin on [messenger] with an app [context]. */
        fun register(messenger: BinaryMessenger, context: Context) {
            val channel = MethodChannel(messenger, ZuraffaMessagingContract.CHANNEL_NAME)
            channel.setMethodCallHandler(ZuraffaMessagingPlugin(ZuraffaMessagingStore(context)))
        }
    }
}

# zuraffa_messaging

Interface-based messaging for the [Zuraffa](https://pub.dev/packages/zuraffa)
ecosystem — any messaging backend (SMS gateway, push service, SMTP, chat
webhook) implements `MessageTransport` behind one channel-routed facade.

## Packages

| Package | Description |
| -- | -- |
| [`packages/zuraffa_messaging`](packages/zuraffa_messaging/) | App-facing package: `MessageTransport`, `MessagingService`, the platform seam, and the shared channel contract |
| [`packages/zuraffa_messaging_android`](packages/zuraffa_messaging_android/) | Android adapter (Kotlin `ZuraffaMessagingPlugin`, SharedPreferences) + contract conformance kit |
| [`packages/zuraffa_messaging_ios`](packages/zuraffa_messaging_ios/) | iOS adapter (Swift `ZuraffaMessagingPlugin`, UserDefaults) + contract conformance kit |
| [`packages/zuraffa_messaging_macos`](packages/zuraffa_messaging_macos/) | macOS adapter (Swift `ZuraffaMessagingPlugin`, UserDefaults) + contract conformance kit |

Built on the [Zuraffa](https://pub.dev/packages/zuraffa) framework as part
of the zuraffa package family (`zuraffa_auth`, `zuraffa_permissions`, …).

## Publishing

Publish from each package directory (`packages/<name>`); the federated
adapters declare their in-family dependencies hosted, so the app-facing
package goes first. See [`PUBLISH.md`](PUBLISH.md) and `scripts/` for the
publish pipeline.

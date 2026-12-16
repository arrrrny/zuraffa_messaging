# zuraffa_messaging

Interface-based messaging for the [Zuraffa](https://pub.dev/packages/zuraffa)
ecosystem — any messaging backend (SMS gateway, push service, SMTP, chat
webhook) implements `MessageTransport` behind one channel-routed facade.

## Packages

The family is one Dart pub workspace ([`pubspec.yaml`](pubspec.yaml)).

| Package | Description |
| -- | -- |
| [`packages/zuraffa_messaging`](packages/zuraffa_messaging/) | App-facing package: `MessageTransport`, `MessagingService`, the module, and the endorsed platform registrations |
| [`packages/zuraffa_messaging_platform_interface`](packages/zuraffa_messaging_platform_interface/) | The platform contract: the versioned channel contract, the token-verified `ZuraffaMessagingPlatform` seam over `ZfaPlatformPort`, and the conformance kit |
| [`packages/zuraffa_messaging_android`](packages/zuraffa_messaging_android/) | Android adapter (Kotlin `ZuraffaMessagingPlugin`, SharedPreferences) + contract conformance kit |
| [`packages/zuraffa_messaging_ios`](packages/zuraffa_messaging_ios/) | iOS adapter (Swift `ZuraffaMessagingPlugin`, UserDefaults) + contract conformance kit |
| [`packages/zuraffa_messaging_macos`](packages/zuraffa_messaging_macos/) | macOS adapter (Swift `ZuraffaMessagingPlugin`, UserDefaults) + contract conformance kit |

Built on the [Zuraffa](https://pub.dev/packages/zuraffa) framework as part
of the zuraffa package family (`zuraffa_auth`, `zuraffa_permissions`, …).

## Publishing

Publish from each package directory (`packages/<name>`); every in-family
dependency is declared hosted, so the publish order follows the dependency
graph (`_platform_interface` → adapters → app-facing). See
[`PUBLISH.md`](PUBLISH.md) and `scripts/` for the publish pipeline.

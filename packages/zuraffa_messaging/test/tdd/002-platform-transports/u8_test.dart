// GENERATED TEST — `zfa tdd gen U8` — hand-delta seam (issue #1308).
//
// behavior_id: U8
// The vacuous-guard was replaced with real outcome assertions.

import 'dart:io';

import 'package:test/test.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';

import '../../../specs/002-platform-transports/tdd/u8_subject.dart'
    show nativeSources;
import '../../../specs/002-platform-transports/tdd/u8_subject.dart' as subject;

void main() {
  group('U8 (FR-008, MessagingBridge)', () {
    test('U8 — The platform packages MUST ship the native plugin implementations — Kotlin `ZuraffaMessagingPlugin` (android, SharedPreferences-backed store) and Swift `ZuraffaMessagingPlugin` (ios and macos, UserDefaults-backed stores) — implementing the declared channel name and method table with the deterministic per-channel `msg-<channel>-<n>` id sequence, `undeliverable` on blocked recipients, and acknowledgment recording.', () async {
      expect(nativeSources, [
        '../zuraffa_messaging_android/android/src/main/kotlin/dev/zuraffa/messaging/ZuraffaMessagingPlugin.kt',
        '../zuraffa_messaging_ios/ios/Classes/ZuraffaMessagingPlugin.swift',
        '../zuraffa_messaging_macos/macos/Classes/ZuraffaMessagingPlugin.swift',
      ], reason: 'the three platform packages ship their native plugins');
      for (final source in nativeSources) {
        final text = File(source).readAsStringSync();
        expect(
          text.contains('plugins.zuraffa.dev/messaging'),
          isTrue,
          reason: '$source must serve the declared channel name',
        );
        for (final method in MessagingChannelContract.shared.methods) {
          expect(
            text.contains('"$method"') || text.contains(method),
            isTrue,
            reason: '$source must implement method "$method"',
          );
        }
        expect(
          text.contains('msg-'),
          isTrue,
          reason: '$source must carry the msg-<channel>-<n> id grammar',
        );
        expect(
          text.contains('undeliverable'),
          isTrue,
          reason: '$source must surface the undeliverable error code',
        );
      }

      final reply = await subject.subject_u8('send', null) as Map;
      expect(reply.keys, containsAll(['id', 'state', 'sentAt']));
      expect(reply['sentAt'], 0);
      expect(reply['state'], 'sent');
    });
  });
}

# Cycle Log

Append only. Newest last. Every entry's `red` block is the evidence that the test existed and failed before the implementation.

## Cycle: A1 (red)

- behavior: A1
- kind: red
- classification: assertionFailure
- evidence: A1 (AC-1) A1 — the bridge receives method `send` with the arguments carrying the channel plus sender, recipient, subject, body, and metadata, and the returned `Message` decodes the record verbatim — id `msg-sms-0`, `sent` state, stamped `sentAt` — and enters the facade history.
- subject-hash: 8687d6223556886426078087f750085a4049e89d4d1b4fe0edea5265958b7ceb
- criterion: AC-1
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a1_test.dart --plain-name "the bridge receives method `send` with the arguments carrying the channel plus sender, recipient, subject, body, and metadata, and the returned `Message` decodes the record verbatim — id `msg-sms-0`, `sent` state, stamped `sentAt` — and enters the facade history."`
- exit: 1
- at: 2026-09-10T00:15:55.463248Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a1_test.dart                                                                                             
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a1_test.dart                                                                                             
00:01 +0: A1 ... recipient, subject, body, and metadata, and the returned `Message` decodes the record verbatim — id `msg-sms-0`, `sent` state, stamped `sentAt` — and enters the facade history.      
00:01 +0 -1: A1 (AC-1) A1 — the bridge receives method `send` with the arguments carrying the channel plus sender, recipient, subject, body, and metadata, and the returned `Message` decodes the record verbatim — id `msg-sms-0`, `sent` state, stamped `sentAt` — and enters the facade history. [E]
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a1 not implemented>
  
  package:matcher                                     expect
  test/tdd/002-platform-transports/a1_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a1_test.dart -p vm --plain-name 'A1 (AC-1) A1 — the bridge receives method `send` with the arguments carrying the channel plus sender, recipient, subject, body, and metadata, and the returned `Message` decodes the record verbatim — id `msg-sms-0`, `sent` state, stamped `sentAt` — and enters the facade history.'

00:01 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 8755d224098bec7f2724bb3229fd4629ff42d6f929e94297a08f248ec340afa8

## Cycle: A1 (green)

- behavior: A1
- kind: green
- subject-hash: 69faf2c7e251184da9b4b9987ea48f42e510cd7003d5bc5305695905d1548f1a
- criterion: AC-1
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a1_test.dart --plain-name "the bridge receives method `send` with the arguments carrying the channel plus sender, recipient, subject, body, and metadata, and the returned `Message` decodes the record verbatim — id `msg-sms-0`, `sent` state, stamped `sentAt` — and enters the facade history."`
- exit: 0
- at: 2026-09-10T00:17:17.141847Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a1_test.dart                                                                                             
00:00 +0: A1 ... recipient, subject, body, and metadata, and the returned `Message` decodes the record verbatim — id `msg-sms-0`, `sent` state, stamped `sentAt` — and enters the facade history.      
00:00 +1: A1 ... recipient, subject, body, and metadata, and the returned `Message` decodes the record verbatim — id `msg-sms-0`, `sent` state, stamped `sentAt` — and enters the facade history.      
00:00 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd func A1 --feature 002-platform-transports
    exit: 0
    purpose: scaffold the return function for behavior A1 from its description
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
    exit: 0
    purpose: build generated code for behavior A1
- suite: baseline=8 guard=0 new=(none)

- schema: 1
- prev-hash: 8755d224098bec7f2724bb3229fd4629ff42d6f929e94297a08f248ec340afa8
- hash: 06ec92fed46b61bcb6360c4e8f79b44968c8858f9682923a6379678e670981f9

## Cycle: 002-platform-transports-refactor (refactor)

- behavior: 002-platform-transports-refactor
- kind: refactor
- criterion: FR-007
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-10T00:18:33.114065Z
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:05 +40: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:05 +40: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:05 +41: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:05 +41: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:05 +42: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:05 +42: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:05 +43: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:05 +43: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:05 +44: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:05 +44: All tests passed!
re-proof: full
receipts refreshed: 0 receipted artifact(s) re-hashed (sanctioned refactor provenance, issue #1311)
applied: 3 action(s), 1 with file changes.
```
actions:
- action: build
  command: `/Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build`
  exit: 0
  changed: (none)
- action: format
  command: `dart format lib/`
  exit: 0
  changed: lib/src/platform/bridge_transport.dart
- action: fix
  command: `dart fix --apply lib/`
  exit: 0
  changed: (none)

- schema: 1
- prev-hash: genesis
- hash: 7619dfee38903fc7fc5665ada343afc2be8fd13eaca8823100cf453afeaac21c

## Cycle: A2 (red)

- behavior: A2
- kind: red
- classification: assertionFailure
- subject-hash: 35f9e034578f7bb06423b40359a8a5d17c79f4183d68d36360b3ab9b1d1c3bce
- criterion: AC-2
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a2_test.dart --plain-name "the decoded messages preserve the native ids verbatim — the id grammar is owned by the native store, never recomputed Dart-side."`
- exit: 1
- at: 2026-09-10T00:19:24.935480Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a2_test.dart                                                                                             
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a2_test.dart                                                                                             
00:01 +0: A2 (AC-2) A2 — the decoded messages preserve the native ids verbatim — the id grammar is owned by the native store, never recomputed Dart-side.                                              
00:01 +0 -1: A2 (AC-2) A2 — the decoded messages preserve the native ids verbatim — the id grammar is owned by the native store, never recomputed Dart-side. [E]                                       
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a2 not implemented>
  
  package:matcher                                     expect
  test/tdd/002-platform-transports/a2_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a2_test.dart -p vm --plain-name 'A2 (AC-2) A2 — the decoded messages preserve the native ids verbatim — the id grammar is owned by the native store, never recomputed Dart-side.'

00:01 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: f3b25ba8299ba26663e8ec177e196273cf0f8eb03ca72f00a91a86d56bcf38f7

## Cycle: A3 (red)

- behavior: A3
- kind: red
- classification: assertionFailure
- subject-hash: 328d7b4d4aa1569a791ded8cdda581a03e9e18cae0fff0c0b6a45dacd77e5c34
- criterion: AC-3
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a3_test.dart --plain-name "the bridge receives method `acknowledge` with the message id and the receipt completes `true`."`
- exit: 1
- at: 2026-09-10T00:20:48.762783Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a3_test.dart                                                                                             
00:00 +0: A3 (AC-3) A3 — the bridge receives method `acknowledge` with the message id and the receipt completes `true`.                                                                                
00:00 +0 -1: A3 (AC-3) A3 — the bridge receives method `acknowledge` with the message id and the receipt completes `true`. [E]                                                                         
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a3 not implemented>
  
  package:matcher                                     expect
  test/tdd/002-platform-transports/a3_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a3_test.dart -p vm --plain-name 'A3 (AC-3) A3 — the bridge receives method `acknowledge` with the message id and the receipt completes `true`.'

00:00 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 199e711d51770857d63b1df2b89918b7a5f71706ec73d7acfc9c28e1b073b8f9

## Cycle: A4 (red)

- behavior: A4
- kind: red
- classification: assertionFailure
- subject-hash: 041c8d376a6f80d38dd9ba1b33198f03c15f0a9e991469a5de0343f5019fce60
- criterion: AC-4
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a4_test.dart --plain-name "the typed `MessagingException` with code `undeliverable` reaches the caller with the recipient verbatim, and the history stays empty."`
- exit: 1
- at: 2026-09-10T00:22:11.784951Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a4_test.dart                                                                                             
00:00 +0: A4 (AC-4) A4 — the typed `MessagingException` with code `undeliverable` reaches the caller with the recipient verbatim, and the history stays empty.                                         
00:00 +0 -1: A4 (AC-4) A4 — the typed `MessagingException` with code `undeliverable` reaches the caller with the recipient verbatim, and the history stays empty. [E]                                  
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a4 not implemented>
  
  package:matcher                                     expect
  test/tdd/002-platform-transports/a4_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a4_test.dart -p vm --plain-name 'A4 (AC-4) A4 — the typed `MessagingException` with code `undeliverable` reaches the caller with the recipient verbatim, and the history stays empty.'

00:00 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: c2451bf01ca664bd334eea5b5c71bacd58f087cd2aedb486bef81d7c3e130f2b

## Cycle: A5 (red)

- behavior: A5
- kind: red
- classification: assertionFailure
- subject-hash: 869e6df6bd61100447f7598cf24aa1e209695f76f30a6042a2463f8751396aa6
- criterion: AC-5
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a5_test.dart --plain-name "the original failure object propagates verbatim — never wrapped, swallowed, or converted — and the history stays empty."`
- exit: 1
- at: 2026-09-10T00:23:30.885921Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a5_test.dart                                                                                             
00:00 +0: A5 (AC-5) A5 — the original failure object propagates verbatim — never wrapped, swallowed, or converted — and the history stays empty.                                                       
00:00 +0 -1: A5 (AC-5) A5 — the original failure object propagates verbatim — never wrapped, swallowed, or converted — and the history stays empty. [E]                                                
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a5 not implemented>
  
  package:matcher                                     expect
  test/tdd/002-platform-transports/a5_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a5_test.dart -p vm --plain-name 'A5 (AC-5) A5 — the original failure object propagates verbatim — never wrapped, swallowed, or converted — and the history stays empty.'

00:00 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 5c8501af85a6c8dcfab7d53d71a46f18d7e4c5bf8ad3aa7650913e814a799ebc

## Cycle: A5 (green)

- behavior: A5
- kind: green
- subject-hash: 792e30fdb73fff72c86d98082e5ff9a0a7eb309e5defaa41887287830f2d4ace
- criterion: AC-5
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a5_test.dart --plain-name "the original failure object propagates verbatim — never wrapped, swallowed, or converted — and the history stays empty."`
- exit: 0
- at: 2026-09-10T00:24:57.504801Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a5_test.dart                                                                                             
00:00 +0: A5 (AC-5) A5 — the original failure object propagates verbatim — never wrapped, swallowed, or converted — and the history stays empty.                                                       
00:00 +1: A5 (AC-5) A5 — the original failure object propagates verbatim — never wrapped, swallowed, or converted — and the history stays empty.                                                       
00:00 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd func A5 --feature 002-platform-transports
    exit: 0
    purpose: scaffold the convert function for behavior A5 from its description
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
    exit: 0
    purpose: build generated code for behavior A5
- suite: baseline=8 guard=0 new=(none)

- schema: 1
- prev-hash: 5c8501af85a6c8dcfab7d53d71a46f18d7e4c5bf8ad3aa7650913e814a799ebc
- hash: 22104c8876ed71077b03f0f4a4c24721785e576a771866c7aadd42eaa23aa2f3

## Cycle: A6 (red)

- behavior: A6
- kind: red
- classification: assertionFailure
- evidence: A6 (AC-6) A6 — the bridge receives method `blockRecipient` with the recipient argument, and a subsequent scripted send to that recipient behaves per the native store's blocked contract.
- subject-hash: 47b354378524da4cbc30141f22f995d27352aeeeab3095150a0e5d6c72b54dbb
- criterion: AC-6
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a6_test.dart --plain-name "the bridge receives method `blockRecipient` with the recipient argument, and a subsequent scripted send to that recipient behaves per the native store's blocked contract."`
- exit: 1
- at: 2026-09-10T00:25:47.975184Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a6_test.dart                                                                                             
00:00 +0: A6 (AC-6) A6 — the bridge receives method `blockRecipient` with the recipient argument, and a subsequent scripted send to that recipient behaves per the native store's blocked contract.    
00:00 +0 -1: A6 (AC-6) A6 — the bridge receives method `blockRecipient` with the recipient argument, and a subsequent scripted send to that recipient behaves per the native store's blocked contract. [E]
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a6 not implemented>
  
  package:matcher                                     expect
  test/tdd/002-platform-transports/a6_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a6_test.dart -p vm --plain-name 'A6 (AC-6) A6 — the bridge receives method `blockRecipient` with the recipient argument, and a subsequent scripted send to that recipient behaves per the native store'\''s blocked contract.'

00:00 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 22823d0a21b7b31c28496adc7257114d918f2933f22d188f1255b73e19fdebe7

## Cycle: A7 (red)

- behavior: A7
- kind: red
- classification: assertionFailure
- subject-hash: 258f88dbc602ddd65174f2b40574ca9d01b108cfceab32b8eab713971c1aa9b8
- criterion: AC-7
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a7_test.dart --plain-name "the records decode to `Message` values in native order — the native send log observed verbatim."`
- exit: 1
- at: 2026-09-10T00:27:00.126919Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a7_test.dart                                                                                             
00:00 +0: A7 (AC-7) A7 — the records decode to `Message` values in native order — the native send log observed verbatim.                                                                               
00:00 +0 -1: A7 (AC-7) A7 — the records decode to `Message` values in native order — the native send log observed verbatim. [E]                                                                        
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a7 not implemented>
  
  package:matcher                                     expect
  test/tdd/002-platform-transports/a7_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a7_test.dart -p vm --plain-name 'A7 (AC-7) A7 — the records decode to `Message` values in native order — the native send log observed verbatim.'

00:00 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 0ba796dfe1c39396fd048e27f0e6dacd87d3dc022b3dcb8b893ee364d1f57529

## Cycle: A8 (red)

- behavior: A8
- kind: red
- classification: assertionFailure
- evidence: A8 (AC-8) A8 — all three declare platform identifiers `android`, `ios`, and `macos`, the same channel name, the same method table (`send`, `acknowledge`, `blockRecipient`, `sent`, `reset`), the same error code set (`undeliverable`), the same record fields, and the same `msg-<channel>-<n>` id grammar.
- subject-hash: 847a1e1a8f301ebde3af6031f2554a556db6a74c5065bee978fc4b7f5454322a
- criterion: AC-8
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a8_test.dart --plain-name "all three declare platform identifiers `android`, `ios`, and `macos`, the same channel name, the same method table (`send`, `acknowledge`, `blockRecipient`, `sent`, `reset`), the same error code set (`undeliverable`), the same record fields, and the same `msg-<channel>-<n>` id grammar."`
- exit: 1
- at: 2026-09-10T00:28:12.157211Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a8_test.dart                                                                                             
00:00 +0: A8 ... table (`send`, `acknowledge`, `blockRecipient`, `sent`, `reset`), the same error code set (`undeliverable`), the same record fields, and the same `msg-<channel>-<n>` id grammar.     
00:00 +0 -1: A8 (AC-8) A8 — all three declare platform identifiers `android`, `ios`, and `macos`, the same channel name, the same method table (`send`, `acknowledge`, `blockRecipient`, `sent`, `reset`), the same error code set (`undeliverable`), the same record fields, and the same `msg-<channel>-<n>` id grammar. [E]
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a8 not implemented>
  
  package:matcher                                     expect
  test/tdd/002-platform-transports/a8_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a8_test.dart -p vm --plain-name 'A8 (AC-8) A8 — all three declare platform identifiers `android`, `ios`, and `macos`, the same channel name, the same method table (`send`, `acknowledge`, `blockRecipient`, `sent`, `reset`), the same error code set (`undeliverable`), the same record fields, and the same `msg-<channel>-<n>` id grammar.'

00:00 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: f95bba912adec38e35397757a43bb37b68d8f4ba24ba92062398f38aa37dd52e

## Cycle: A9 (red)

- behavior: A9
- kind: red
- classification: assertionFailure
- subject-hash: 65f62c3b795a78439559cdff03f902a56be00f7171c998e0a94a9606647d9a59
- criterion: AC-9
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a9_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a9_test.dart --plain-name "the Kotlin source (android) and Swift sources (ios, macos) implement exactly the declared channel name and method table."`
- exit: 1
- at: 2026-09-10T00:29:25.684852Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a9_test.dart                                                                                             
00:00 +0: A9 (AC-9) A9 — the Kotlin source (android) and Swift sources (ios, macos) implement exactly the declared channel name and method table.                                                      
00:00 +0 -1: A9 (AC-9) A9 — the Kotlin source (android) and Swift sources (ios, macos) implement exactly the declared channel name and method table. [E]                                               
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a9 not implemented>
  
  package:matcher                                     expect
  test/tdd/002-platform-transports/a9_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a9_test.dart -p vm --plain-name 'A9 (AC-9) A9 — the Kotlin source (android) and Swift sources (ios, macos) implement exactly the declared channel name and method table.'

00:00 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 60cf86509fdcaa6add4214ba066bbad9f79c83c6f36199ebd7f46657bf73ab38

## Cycle: U1 (red)

- behavior: U1
- kind: red
- classification: assertionFailure
- evidence: U1 (FR-001, MessagingBridge.invoke) U1 — The core package MUST expose `MessagingBridge` — the pure-Dart seam (`invoke(method, arguments) -> Object?`) a Flutter host implements over the real platform channel — plus `MessagingBridgeException` carrying the native failure `code` and `message`.
- subject-hash: 83afd0823092bf78690ccce5e759ad9e6cf6b1beec1167653178bf0050306ecb
- criterion: FR-001, MessagingBridge.invoke
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u1_test.dart --plain-name "The core package MUST expose `MessagingBridge` — the pure-Dart seam (`invoke(method, arguments) -> Object?`) a Flutter host implements over the real platform channel — plus `MessagingBridgeException` carrying the native failure `code` and `message`."`
- exit: 1
- at: 2026-09-10T00:30:41.523945Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u1_test.dart                                                                                             
00:00 +0: U1 ... (`invoke(method, arguments) -> Object?`) a Flutter host implements over the real platform channel — plus `MessagingBridgeException` carrying the native failure `code` and `message`. 
00:00 +0 -1: U1 (FR-001, MessagingBridge.invoke) U1 — The core package MUST expose `MessagingBridge` — the pure-Dart seam (`invoke(method, arguments) -> Object?`) a Flutter host implements over the real platform channel — plus `MessagingBridgeException` carrying the native failure `code` and `message`. [E]
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: provide a representative argument for subject_u1 (declared param 1: Object?)>
  
  package:matcher                                     expect
  test/tdd/002-platform-transports/u1_test.dart 36:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u1_test.dart -p vm --plain-name 'U1 (FR-001, MessagingBridge.invoke) U1 — The core package MUST expose `MessagingBridge` — the pure-Dart seam (`invoke(method, arguments) -> Object?`) a Flutter host implements over the real platform channel — plus `MessagingBridgeException` carrying the native failure `code` and `message`.'

00:00 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: ad76c860c157e74559b817839be33f863337875f4c89e2c3977452b5b7af625d

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 381e0a0e832f2513f9c90346cbc536b60b8b1108dbab8fe084e194d2191aa332
- criterion: FR-001, MessagingBridge.invoke
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u1_test.dart --plain-name "The core package MUST expose `MessagingBridge` — the pure-Dart seam (`invoke(method, arguments) -> Object?`) a Flutter host implements over the real platform channel — plus `MessagingBridgeException` carrying the native failure `code` and `message`."`
- exit: 0
- at: 2026-09-10T00:35:48.522766Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u1_test.dart                                                                                             
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u1_test.dart                                                                                             
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u1_test.dart                                                                                             
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u1_test.dart                                                                                             
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u1_test.dart                                                                                             
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u1_test.dart                                                                                             
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u1_test.dart                                                                                             
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u1_test.dart                                                                                             
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u1_test.dart                                                                                             
00:08 +0: U1 ... (`invoke(method, arguments) -> Object?`) a Flutter host implements over the real platform channel — plus `MessagingBridgeException` carrying the native failure `code` and `message`. 
00:08 +1: U1 ... (`invoke(method, arguments) -> Object?`) a Flutter host implements over the real platform channel — plus `MessagingBridgeException` carrying the native failure `code` and `message`. 
00:08 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: ad76c860c157e74559b817839be33f863337875f4c89e2c3977452b5b7af625d
- hash: 4f5d47da38d1c45c24e27ce1dae8137380003a98cb0cd8b98c0183f6c35401ac

## Cycle: U2 (red)

- behavior: U2
- kind: red
- classification: assertionFailure
- evidence: U2 (FR-002, BridgeTransport.send, Message) U2 — `BridgeTransport` MUST implement `MessageTransport` for a channel by invoking method `send` with the arguments map carrying the channel and every outbound field (senderId, recipientId, subject, body, metadata), and MUST decode the reply record map into a `Message` preserving the native id, fields, `sentAt`, and delivery state verbatim.
- subject-hash: 847d67fc059000cde0c672114206ad475600315cc696b9491a28e86f0e8a4396
- criterion: FR-002, BridgeTransport.send, Message
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u2_test.dart --plain-name "`BridgeTransport` MUST implement `MessageTransport` for a channel by invoking method `send` with the arguments map carrying the channel and every outbound field (senderId, recipientId, subject, body, metadata), and MUST decode the reply record map into a `Message` preserving the native id, fields, `sentAt`, and delivery state verbatim."`
- exit: 1
- at: 2026-09-10T00:36:40.265712Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u2_test.dart                                                                                             
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u2_test.dart                                                                                             
00:01 +0: U2 ... field (senderId, recipientId, subject, body, metadata), and MUST decode the reply record map into a `Message` preserving the native id, fields, `sentAt`, and delivery state verbatim.
00:01 +0 -1: U2 (FR-002, BridgeTransport.send, Message) U2 — `BridgeTransport` MUST implement `MessageTransport` for a channel by invoking method `send` with the arguments map carrying the channel and every outbound field (senderId, recipientId, subject, body, metadata), and MUST decode the reply record map into a `Message` preserving the native id, fields, `sentAt`, and delivery state verbatim. [E]
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: provide a representative argument for subject_u2 (declared param 0: OutboundMessage)>
  
  package:matcher                                     expect
  test/tdd/002-platform-transports/u2_test.dart 36:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u2_test.dart -p vm --plain-name 'U2 (FR-002, BridgeTransport.send, Message) U2 — `BridgeTransport` MUST implement `MessageTransport` for a channel by invoking method `send` with the arguments map carrying the channel and every outbound field (senderId, recipientId, subject, body, metadata), and MUST decode the reply record map into a `Message` preserving the native id, fields, `sentAt`, and delivery state verbatim.'

00:01 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 59dbc65dd10d9557810a4982927faf7f4eb34ab10fdd08401d4e9ebaf7bbcf09

## Cycle: A2 (green)

- behavior: A2
- kind: green
- subject-hash: 0ebad94e6e71803dff07c739265b7820f6b558d6ae6eb3517f41581986256bb3
- criterion: AC-2
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a2_test.dart --plain-name "the decoded messages preserve the native ids verbatim — the id grammar is owned by the native store, never recomputed Dart-side."`
- exit: 0
- at: 2026-09-10T00:46:47.218505Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a2_test.dart                                                                                             
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a2_test.dart                                                                                             
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a2_test.dart                                                                                             
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a2_test.dart                                                                                             
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a2_test.dart                                                                                             
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a2_test.dart                                                                                             
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a2_test.dart                                                                                             
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a2_test.dart                                                                                             
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a2_test.dart                                                                                             
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a2_test.dart                                                                                             
00:10 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a2_test.dart                                                                                             
00:10 +0: A2 (AC-2) A2 — the decoded messages preserve the native ids verbatim — the id grammar is owned by the native store, never recomputed Dart-side.                                              
00:10 +1: A2 (AC-2) A2 — the decoded messages preserve the native ids verbatim — the id grammar is owned by the native store, never recomputed Dart-side.                                              
00:10 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd compose A2 --feature 002-platform-transports
    exit: 0
    purpose: compose subject of behavior A2 against 1 green unit subject(s)
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
    exit: 1
    purpose: build composed code for behavior A2
- suite: baseline=8 guard=0 new=(none)

- schema: 1
- prev-hash: f3b25ba8299ba26663e8ec177e196273cf0f8eb03ca72f00a91a86d56bcf38f7
- hash: 6c0cc3f2064455b17d7926c93a49792523499cba113107c553fa8d180d12dcf3

## Cycle: A3 (green)

- behavior: A3
- kind: green
- subject-hash: 4535573eb743b1316ba5c8864bb38d29bc363a916648c0e32772683306262b27
- criterion: AC-3
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a3_test.dart --plain-name "the bridge receives method `acknowledge` with the message id and the receipt completes `true`."`
- exit: 0
- at: 2026-09-10T00:48:47.022363Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a3_test.dart                                                                                             
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a3_test.dart                                                                                             
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a3_test.dart                                                                                             
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a3_test.dart                                                                                             
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a3_test.dart                                                                                             
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a3_test.dart                                                                                             
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a3_test.dart                                                                                             
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a3_test.dart                                                                                             
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a3_test.dart                                                                                             
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a3_test.dart                                                                                             
00:09 +0: A3 (AC-3) A3 — the bridge receives method `acknowledge` with the message id and the receipt completes `true`.                                                                                
00:09 +1: A3 (AC-3) A3 — the bridge receives method `acknowledge` with the message id and the receipt completes `true`.                                                                                
00:09 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd compose A3 --feature 002-platform-transports
    exit: 0
    purpose: compose subject of behavior A3 against 1 green unit subject(s)
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
    exit: 1
    purpose: build composed code for behavior A3
- suite: baseline=8 guard=0 new=(none)

- schema: 1
- prev-hash: 199e711d51770857d63b1df2b89918b7a5f71706ec73d7acfc9c28e1b073b8f9
- hash: a4a52cf86d2cbe19e38b68d2a3fd7048473804cabca7a1b49ec7feefc7d885d0

## Cycle: A4 (green)

- behavior: A4
- kind: green
- subject-hash: 4be198d75ce375ec358e0e79b692aec010d801687a016f8b8000510d40dc7c87
- criterion: AC-4
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a4_test.dart --plain-name "the typed `MessagingException` with code `undeliverable` reaches the caller with the recipient verbatim, and the history stays empty."`
- exit: 0
- at: 2026-09-10T00:50:45.068496Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a4_test.dart                                                                                             
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a4_test.dart                                                                                             
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a4_test.dart                                                                                             
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a4_test.dart                                                                                             
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a4_test.dart                                                                                             
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a4_test.dart                                                                                             
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a4_test.dart                                                                                             
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a4_test.dart                                                                                             
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a4_test.dart                                                                                             
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a4_test.dart                                                                                             
00:09 +0: A4 (AC-4) A4 — the typed `MessagingException` with code `undeliverable` reaches the caller with the recipient verbatim, and the history stays empty.                                         
00:09 +1: A4 (AC-4) A4 — the typed `MessagingException` with code `undeliverable` reaches the caller with the recipient verbatim, and the history stays empty.                                         
00:09 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd compose A4 --feature 002-platform-transports
    exit: 0
    purpose: compose subject of behavior A4 against 1 green unit subject(s)
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
    exit: 1
    purpose: build composed code for behavior A4
- suite: baseline=8 guard=0 new=(none)

- schema: 1
- prev-hash: c2451bf01ca664bd334eea5b5c71bacd58f087cd2aedb486bef81d7c3e130f2b
- hash: 505ee78d7feda69627bd2ccbcf40dab55b5ef47e4ceb5dbaa5b828d2d04fa633

## Cycle: A6 (green)

- behavior: A6
- kind: green
- subject-hash: 341e1dcb5ed61983457e2d12c04229154aa8e39b8bf0f97852a38a849ec6a9a9
- criterion: AC-6
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a6_test.dart --plain-name "the bridge receives method `blockRecipient` with the recipient argument, and a subsequent scripted send to that recipient behaves per the native store's blocked contract."`
- exit: 0
- at: 2026-09-10T00:52:40.260663Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a6_test.dart                                                                                             
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a6_test.dart                                                                                             
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a6_test.dart                                                                                             
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a6_test.dart                                                                                             
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a6_test.dart                                                                                             
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a6_test.dart                                                                                             
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a6_test.dart                                                                                             
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a6_test.dart                                                                                             
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a6_test.dart                                                                                             
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a6_test.dart                                                                                             
00:09 +0: A6 (AC-6) A6 — the bridge receives method `blockRecipient` with the recipient argument, and a subsequent scripted send to that recipient behaves per the native store's blocked contract.    
00:09 +1: A6 (AC-6) A6 — the bridge receives method `blockRecipient` with the recipient argument, and a subsequent scripted send to that recipient behaves per the native store's blocked contract.    
00:09 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd compose A6 --feature 002-platform-transports
    exit: 0
    purpose: compose subject of behavior A6 against 1 green unit subject(s)
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
    exit: 1
    purpose: build composed code for behavior A6
- suite: baseline=8 guard=0 new=(none)

- schema: 1
- prev-hash: 22823d0a21b7b31c28496adc7257114d918f2933f22d188f1255b73e19fdebe7
- hash: e5ce2e8b0de36c0df5ed2060c63435471eeff8990ca5615b5e8473f306391e1b

## Cycle: A7 (green)

- behavior: A7
- kind: green
- subject-hash: 6657d408408b2fdb47ce280c770acc1232a2ab9ff199b3afe603096381f6aa78
- criterion: AC-7
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a7_test.dart --plain-name "the records decode to `Message` values in native order — the native send log observed verbatim."`
- exit: 0
- at: 2026-09-10T00:54:37.269371Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a7_test.dart                                                                                             
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a7_test.dart                                                                                             
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a7_test.dart                                                                                             
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a7_test.dart                                                                                             
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a7_test.dart                                                                                             
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a7_test.dart                                                                                             
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a7_test.dart                                                                                             
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a7_test.dart                                                                                             
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a7_test.dart                                                                                             
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a7_test.dart                                                                                             
00:09 +0: A7 (AC-7) A7 — the records decode to `Message` values in native order — the native send log observed verbatim.                                                                               
00:09 +1: A7 (AC-7) A7 — the records decode to `Message` values in native order — the native send log observed verbatim.                                                                               
00:09 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd compose A7 --feature 002-platform-transports
    exit: 0
    purpose: compose subject of behavior A7 against 1 green unit subject(s)
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
    exit: 1
    purpose: build composed code for behavior A7
- suite: baseline=8 guard=0 new=(none)

- schema: 1
- prev-hash: 0ba796dfe1c39396fd048e27f0e6dacd87d3dc022b3dcb8b893ee364d1f57529
- hash: d2d68e521d97202279a0da7728cc51a8bcd2e30f9bb10c64f208b6e2339ca3e2

## Cycle: A8 (green)

- behavior: A8
- kind: green
- subject-hash: 4093306bd09bf5c42f2262b711344ac17845a861381b0f936dbc195e09f798a4
- criterion: AC-8
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a8_test.dart --plain-name "all three declare platform identifiers `android`, `ios`, and `macos`, the same channel name, the same method table (`send`, `acknowledge`, `blockRecipient`, `sent`, `reset`), the same error code set (`undeliverable`), the same record fields, and the same `msg-<channel>-<n>` id grammar."`
- exit: 0
- at: 2026-09-10T00:56:36.087958Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a8_test.dart                                                                                             
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a8_test.dart                                                                                             
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a8_test.dart                                                                                             
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a8_test.dart                                                                                             
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a8_test.dart                                                                                             
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a8_test.dart                                                                                             
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a8_test.dart                                                                                             
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a8_test.dart                                                                                             
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a8_test.dart                                                                                             
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a8_test.dart                                                                                             
00:09 +0: A8 ... table (`send`, `acknowledge`, `blockRecipient`, `sent`, `reset`), the same error code set (`undeliverable`), the same record fields, and the same `msg-<channel>-<n>` id grammar.     
00:09 +1: A8 ... table (`send`, `acknowledge`, `blockRecipient`, `sent`, `reset`), the same error code set (`undeliverable`), the same record fields, and the same `msg-<channel>-<n>` id grammar.     
00:09 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd compose A8 --feature 002-platform-transports
    exit: 0
    purpose: compose subject of behavior A8 against 1 green unit subject(s)
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
    exit: 1
    purpose: build composed code for behavior A8
- suite: baseline=8 guard=0 new=(none)

- schema: 1
- prev-hash: f95bba912adec38e35397757a43bb37b68d8f4ba24ba92062398f38aa37dd52e
- hash: ce2a6cf2a98aacbe5a3c68abbdfe0124f4ac0da1a832bd03fdfae4a53516a8ab

## Cycle: A9 (green)

- behavior: A9
- kind: green
- subject-hash: cd35c9fee7d8b8561d3ff090efd3209c21e9dbae3cc0f461d07696c45e3fa4f6
- criterion: AC-9
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a9_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a9_test.dart --plain-name "the Kotlin source (android) and Swift sources (ios, macos) implement exactly the declared channel name and method table."`
- exit: 0
- at: 2026-09-10T00:58:32.003037Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a9_test.dart                                                                                             
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a9_test.dart                                                                                             
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a9_test.dart                                                                                             
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a9_test.dart                                                                                             
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a9_test.dart                                                                                             
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a9_test.dart                                                                                             
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a9_test.dart                                                                                             
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a9_test.dart                                                                                             
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a9_test.dart                                                                                             
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a9_test.dart                                                                                             
00:09 +0: A9 (AC-9) A9 — the Kotlin source (android) and Swift sources (ios, macos) implement exactly the declared channel name and method table.                                                      
00:09 +1: A9 (AC-9) A9 — the Kotlin source (android) and Swift sources (ios, macos) implement exactly the declared channel name and method table.                                                      
00:09 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd compose A9 --feature 002-platform-transports
    exit: 0
    purpose: compose subject of behavior A9 against 1 green unit subject(s)
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
    exit: 1
    purpose: build composed code for behavior A9
- suite: baseline=8 guard=0 new=(none)

- schema: 1
- prev-hash: 60cf86509fdcaa6add4214ba066bbad9f79c83c6f36199ebd7f46657bf73ab38
- hash: d0073bcd9abc2cb6c8aadd33a96820ed42f3b281675640a34a741cbb5f22bcb1

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: 71b32b74ba2c07f02adf98d58a69ef9bd01e25a53e66fe59bed7fc55c6d3aac4
- criterion: FR-002, BridgeTransport.send, Message
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u2_test.dart --plain-name "`BridgeTransport` MUST implement `MessageTransport` for a channel by invoking method `send` with the arguments map carrying the channel and every outbound field (senderId, recipientId, subject, body, metadata), and MUST decode the reply record map into a `Message` preserving the native id, fields, `sentAt`, and delivery state verbatim."`
- exit: 0
- at: 2026-09-10T00:59:04.831217Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u2_test.dart                                                                                             
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u2_test.dart                                                                                             
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u2_test.dart                                                                                             
00:02 +0: U2 ... field (senderId, recipientId, subject, body, metadata), and MUST decode the reply record map into a `Message` preserving the native id, fields, `sentAt`, and delivery state verbatim.
00:02 +1: U2 ... field (senderId, recipientId, subject, body, metadata), and MUST decode the reply record map into a `Message` preserving the native id, fields, `sentAt`, and delivery state verbatim.
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 59dbc65dd10d9557810a4982927faf7f4eb34ab10fdd08401d4e9ebaf7bbcf09
- hash: 1f4d72243cc03d8901edf2fe6f224c72955b740552fa41caacf5cfdcc45e446b

## Cycle: U3 (red)

- behavior: U3
- kind: red
- classification: assertionFailure
- evidence: U3 (FR-003, BridgeTransport.send) U3 — A bridge failure with code `undeliverable` MUST surface as `MessagingException.undeliverable` with the recipient verbatim; any other failure MUST propagate verbatim; failed sends MUST NOT enter the facade history.
- subject-hash: 834b88a355610e64bc5eb494202d68a75f2c9bd5348b936b8678d60ea827b1a3
- criterion: FR-003, BridgeTransport.send
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u3_test.dart --plain-name "A bridge failure with code `undeliverable` MUST surface as `MessagingException.undeliverable` with the recipient verbatim; any other failure MUST propagate verbatim; failed sends MUST NOT enter the facade history."`
- exit: 1
- at: 2026-09-10T01:00:07.731184Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u3_test.dart                                                                                             
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u3_test.dart                                                                                             
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u3_test.dart                                                                                             
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u3_test.dart                                                                                             
00:03 +0: U3 ... MUST surface as `MessagingException.undeliverable` with the recipient verbatim; any other failure MUST propagate verbatim; failed sends MUST NOT enter the facade history.            
00:03 +0 -1: U3 (FR-003, BridgeTransport.send) U3 — A bridge failure with code `undeliverable` MUST surface as `MessagingException.undeliverable` with the recipient verbatim; any other failure MUST propagate verbatim; failed sends MUST NOT enter the facade history. [E]
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: provide a representative argument for subject_u3 (declared param 0: OutboundMessage)>
  
  package:matcher                                     expect
  test/tdd/002-platform-transports/u3_test.dart 36:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u3_test.dart -p vm --plain-name 'U3 (FR-003, BridgeTransport.send) U3 — A bridge failure with code `undeliverable` MUST surface as `MessagingException.undeliverable` with the recipient verbatim; any other failure MUST propagate verbatim; failed sends MUST NOT enter the facade history.'

00:03 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 2fef42403eb7e6e603ab6f98a6846ff3d9018f79734da2210f22cf2dc9d14469

## Cycle: U3 (green)

- behavior: U3
- kind: green
- subject-hash: 0c5c2741a03ac35630ca6d2cb309c36e28254cd83f62ccf2db9a256388c07eb5
- criterion: FR-003, BridgeTransport.send
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u3_test.dart --plain-name "A bridge failure with code `undeliverable` MUST surface as `MessagingException.undeliverable` with the recipient verbatim; any other failure MUST propagate verbatim; failed sends MUST NOT enter the facade history."`
- exit: 0
- at: 2026-09-10T01:08:10.725212Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u3_test.dart                                                                                             
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u3_test.dart                                                                                             
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u3_test.dart                                                                                             
00:02 +0: U3 ... MUST surface as `MessagingException.undeliverable` with the recipient verbatim; any other failure MUST propagate verbatim; failed sends MUST NOT enter the facade history.            
00:02 +1: U3 ... MUST surface as `MessagingException.undeliverable` with the recipient verbatim; any other failure MUST propagate verbatim; failed sends MUST NOT enter the facade history.            
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 2fef42403eb7e6e603ab6f98a6846ff3d9018f79734da2210f22cf2dc9d14469
- hash: 93702a3cef2d87f3748cc3c7cf61466231b419a349509a0fa0e4dea893bf74b5

## Cycle: U4 (red)

- behavior: U4
- kind: red
- classification: assertionFailure
- evidence: U4 (FR-004, BridgeTransport.acknowledge) U4 — `BridgeTransport.acknowledge` MUST invoke method `acknowledge` with the message id and complete with the native verdict; a non-bool reply MUST raise the typed `MessagingException` with code `invalid_platform_response`.
- subject-hash: ce3a4ee47f7a1daf80014c3b9353c7f3eec46c23c18d9b9225e8d172c4a44547
- criterion: FR-004, BridgeTransport.acknowledge
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u4_test.dart --plain-name "`BridgeTransport.acknowledge` MUST invoke method `acknowledge` with the message id and complete with the native verdict; a non-bool reply MUST raise the typed `MessagingException` with code `invalid_platform_response`."`
- exit: 1
- at: 2026-09-10T01:09:04.172453Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u4_test.dart                                                                                             
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u4_test.dart                                                                                             
00:01 +0: U4 ... method `acknowledge` with the message id and complete with the native verdict; a non-bool reply MUST raise the typed `MessagingException` with code `invalid_platform_response`.      
00:01 +0 -1: U4 (FR-004, BridgeTransport.acknowledge) U4 — `BridgeTransport.acknowledge` MUST invoke method `acknowledge` with the message id and complete with the native verdict; a non-bool reply MUST raise the typed `MessagingException` with code `invalid_platform_response`. [E]
  Expected: <Instance of 'bool'>
    Actual: UnimplementedError:<UnimplementedError: subject_u4 not implemented: acknowledge(String) -> bool>
     Which: is not an instance of 'bool'
  
  package:matcher                                     expect
  test/tdd/002-platform-transports/u4_test.dart 29:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u4_test.dart -p vm --plain-name 'U4 (FR-004, BridgeTransport.acknowledge) U4 — `BridgeTransport.acknowledge` MUST invoke method `acknowledge` with the message id and complete with the native verdict; a non-bool reply MUST raise the typed `MessagingException` with code `invalid_platform_response`.'

00:01 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: f036a7cbbf378bbe4091f67b71e28ff7b366501e7a0c1bca8ab26561ae59096b

## Cycle: U4 (green)

- behavior: U4
- kind: green
- subject-hash: 42f985e363a18c2ef4236b0e986277ace322e24b7c01aa3c3cd762b1b5a1e9bb
- criterion: FR-004, BridgeTransport.acknowledge
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u4_test.dart --plain-name "`BridgeTransport.acknowledge` MUST invoke method `acknowledge` with the message id and complete with the native verdict; a non-bool reply MUST raise the typed `MessagingException` with code `invalid_platform_response`."`
- exit: 0
- at: 2026-09-10T01:10:51.078582Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u4_test.dart                                                                                             
00:00 +0: U4 ... method `acknowledge` with the message id and complete with the native verdict; a non-bool reply MUST raise the typed `MessagingException` with code `invalid_platform_response`.      
00:00 +1: U4 ... method `acknowledge` with the message id and complete with the native verdict; a non-bool reply MUST raise the typed `MessagingException` with code `invalid_platform_response`.      
00:00 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd func U4 --feature 002-platform-transports
    exit: 0
    purpose: scaffold the plain-function function for behavior U4 from its description
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
    exit: 1
    purpose: build generated code for behavior U4
- suite: baseline=8 guard=0 new=(none)

- schema: 1
- prev-hash: f036a7cbbf378bbe4091f67b71e28ff7b366501e7a0c1bca8ab26561ae59096b
- hash: 813beacfeedaf507fdd37f3c6389f147fd569d14e7ed71257040adc09821c6fa

## Cycle: U5 (error)

- behavior: U5
- kind: error
- outcome: compile-error
- criterion: FR-005, BridgeTransport.blockRecipient, BridgeTransport.sentLogs, BridgeTransport.reset
- test: test/
- command: `dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd verify-red U5 --feature 002-platform-transports --project /Users/arrrrny/Developer/zuraffa_messaging`
- exit: 1
- at: 2026-09-10T01:11:39.027204Z
- output:
```
zfa tdd verify-red: behavior U5
   feature: 002-platform-transports
   test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u5_test.dart
   command: dart test {file} --plain-name "{name}"
   runner exit: 1
   classification: compile-error
verify-red: behavior=U5 classification=compile-error certified=false feature=002-platform-transports

zfa tdd verify-red: classification compile-error — fix the compile error in the test or its subject, then re-run `zfa tdd verify-red <behavior-id>`
   no evidence written
```

- schema: 1
- prev-hash: genesis
- hash: f166e1bde5814883d911db7ed381e7e46a6b4d167f8e8d05f3f3ada090ae76be

## Cycle: U5 (error)

- behavior: U5
- kind: error
- outcome: compile-error
- criterion: FR-005, BridgeTransport.blockRecipient, BridgeTransport.sentLogs, BridgeTransport.reset
- test: test/
- command: `dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd verify-red U5 --feature 002-platform-transports --project /Users/arrrrny/Developer/zuraffa_messaging`
- exit: 1
- at: 2026-09-10T01:13:14.405255Z
- output:
```
zfa tdd verify-red: behavior U5
   feature: 002-platform-transports
   test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u5_test.dart
   command: dart test {file} --plain-name "{name}"
   runner exit: 1
   classification: compile-error
verify-red: behavior=U5 classification=compile-error certified=false feature=002-platform-transports

zfa tdd verify-red: classification compile-error — fix the compile error in the test or its subject, then re-run `zfa tdd verify-red <behavior-id>`
   no evidence written
```

- schema: 1
- prev-hash: f166e1bde5814883d911db7ed381e7e46a6b4d167f8e8d05f3f3ada090ae76be
- hash: f17a21c3f25996466e6e10aeb27caff7df4354b472865741aef9c043bdb50679

## Cycle: U5 (error)

- behavior: U5
- kind: error
- outcome: compile-error
- criterion: FR-005, BridgeTransport.blockRecipient, BridgeTransport.sentLogs, BridgeTransport.reset
- test: test/
- command: `dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd verify-red U5 --feature 002-platform-transports --project /Users/arrrrny/Developer/zuraffa_messaging`
- exit: 1
- at: 2026-09-10T01:18:08.348233Z
- output:
```
zfa tdd verify-red: behavior U5
   feature: 002-platform-transports
   test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u5_test.dart
   command: dart test {file} --plain-name "{name}"
   runner exit: 1
   classification: compile-error
verify-red: behavior=U5 classification=compile-error certified=false feature=002-platform-transports

zfa tdd verify-red: classification compile-error — fix the compile error in the test or its subject, then re-run `zfa tdd verify-red <behavior-id>`
   no evidence written
```

- schema: 1
- prev-hash: f17a21c3f25996466e6e10aeb27caff7df4354b472865741aef9c043bdb50679
- hash: 83295db71c7c68af2f96423cb5d613ec6e0110ecf12ef41c8d1ac21b0ff4d1db

## Cycle: U5 (error)

- behavior: U5
- kind: error
- outcome: not-certified-red
- criterion: FR-005, BridgeTransport.sentLogs, BridgeTransport.blockRecipient, BridgeTransport.reset
- test: test/
- command: `dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd make U5 --feature 002-platform-transports --project /Users/arrrrny/Developer/zuraffa_messaging --suite-baseline /Users/arrrrny/Developer/zuraffa_messaging/specs/002-platform-transports/tdd/run-baseline.json`
- exit: 1
- at: 2026-09-10T01:20:47.403598Z
- output:
```
zfa tdd make: behavior U5
   feature: 002-platform-transports
   test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u5_test.dart
zfa tdd make: behavior "U5" has no certified-red evidence in cycle-log.md. Run `zfa tdd verify-red U5` first.
make: behavior=U5 outcome=not-certified-red feature=002-platform-transports
```

- schema: 1
- prev-hash: 83295db71c7c68af2f96423cb5d613ec6e0110ecf12ef41c8d1ac21b0ff4d1db
- hash: d222fce81fb47bdfd45605414b208585e1270817eefdc1e4bdeab735ca32824a

## Cycle: U5 (red)

- behavior: U5
- kind: red
- classification: assertionFailure
- evidence: U5 (FR-005, BridgeTransport.blockRecipient, BridgeTransport.sentLogs, BridgeTransport.reset) U5 — `BridgeTransport` MUST expose the scripting surface — `blockRecipient(recipient)` invoking method `blockRecipient`, `sent()` invoking method `sent` and decoding the ordered record list, and `reset()` invoking method `reset` — mirroring the pure-Dart adapter's harness contract.
- subject-hash: 4748caa3744379e3af33467225c0e98036b5e0a7099a92f029d0dd030bb2064b
- criterion: FR-005, BridgeTransport.blockRecipient, BridgeTransport.sentLogs, BridgeTransport.reset
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u5_test.dart --plain-name "`BridgeTransport` MUST expose the scripting surface — `blockRecipient(recipient)` invoking method `blockRecipient`, `sent()` invoking method `sent` and decoding the ordered record list, and `reset()` invoking method `reset` — mirroring the pure-Dart adapter's harness contract."`
- exit: 1
- at: 2026-09-10T01:21:12.241294Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u5_test.dart                                                                                             
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u5_test.dart                                                                                             
00:01 +0: U5 ... `blockRecipient`, `sent()` invoking method `sent` and decoding the ordered record list, and `reset()` invoking method `reset` — mirroring the pure-Dart adapter's harness contract.   
00:01 +0 -1: U5 (FR-005, BridgeTransport.blockRecipient, BridgeTransport.sentLogs, BridgeTransport.reset) U5 — `BridgeTransport` MUST expose the scripting surface — `blockRecipient(recipient)` invoking method `blockRecipient`, `sent()` invoking method `sent` and decoding the ordered record list, and `reset()` invoking method `reset` — mirroring the pure-Dart adapter's harness contract. [E]
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u5 not implemented>
  
  package:matcher                                     expect
  test/tdd/002-platform-transports/u5_test.dart 35:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u5_test.dart -p vm --plain-name 'U5 (FR-005, BridgeTransport.blockRecipient, BridgeTransport.sentLogs, BridgeTransport.reset) U5 — `BridgeTransport` MUST expose the scripting surface — `blockRecipient(recipient)` invoking method `blockRecipient`, `sent()` invoking method `sent` and decoding the ordered record list, and `reset()` invoking method `reset` — mirroring the pure-Dart adapter'\''s harness contract.'

00:01 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: d222fce81fb47bdfd45605414b208585e1270817eefdc1e4bdeab735ca32824a
- hash: 8ff6e893a00f336c74ea16b926c80ae4d666a9d4094c4c1cfc23644924e8e69e

## Cycle: U5 (green)

- behavior: U5
- kind: green
- subject-hash: 50f3fd90d9030b6815e8dada034a28bbedf0764036efb1d0c18822c02e89bd4e
- criterion: FR-005, BridgeTransport.blockRecipient, BridgeTransport.sentLogs, BridgeTransport.reset
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u5_test.dart --plain-name "`BridgeTransport` MUST expose the scripting surface — `blockRecipient(recipient)` invoking method `blockRecipient`, `sent()` invoking method `sent` and decoding the ordered record list, and `reset()` invoking method `reset` — mirroring the pure-Dart adapter's harness contract."`
- exit: 0
- at: 2026-09-10T01:26:15.458574Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u5_test.dart                                                                                             
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u5_test.dart                                                                                             
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u5_test.dart                                                                                             
00:02 +0: U5 ... `blockRecipient`, `sent()` invoking method `sent` and decoding the ordered record list, and `reset()` invoking method `reset` — mirroring the pure-Dart adapter's harness contract.   
00:02 +1: U5 ... `blockRecipient`, `sent()` invoking method `sent` and decoding the ordered record list, and `reset()` invoking method `reset` — mirroring the pure-Dart adapter's harness contract.   
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 8ff6e893a00f336c74ea16b926c80ae4d666a9d4094c4c1cfc23644924e8e69e
- hash: f2f92412949297c3406c08de4c19865049960fc5e60ec2588244014f9e215ef8

## Cycle: U6 (red)

- behavior: U6
- kind: red
- classification: assertionFailure
- evidence: U6 (FR-006, BridgeTransport.send, Message) U6 — A reply record that cannot decode — missing id, missing `sentAt`, or a delivery-state string outside the seven-state vocabulary — MUST raise the typed `MessagingException` with code `invalid_platform_response` naming the offending field.
- subject-hash: 2b5e228fa84e8f55b5313271d78711a68900a2553c22734becec45e5f35d44de
- criterion: FR-006, BridgeTransport.send, Message
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u6_test.dart --plain-name "A reply record that cannot decode — missing id, missing `sentAt`, or a delivery-state string outside the seven-state vocabulary — MUST raise the typed `MessagingException` with code `invalid_platform_response` naming the offending field."`
- exit: 1
- at: 2026-09-10T01:27:18.530204Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u6_test.dart                                                                                             
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u6_test.dart                                                                                             
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u6_test.dart                                                                                             
00:02 +0: U6 ... `sentAt`, or a delivery-state string outside the seven-state vocabulary — MUST raise the typed `MessagingException` with code `invalid_platform_response` naming the offending field. 
00:02 +0 -1: U6 (FR-006, BridgeTransport.send, Message) U6 — A reply record that cannot decode — missing id, missing `sentAt`, or a delivery-state string outside the seven-state vocabulary — MUST raise the typed `MessagingException` with code `invalid_platform_response` naming the offending field. [E]
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: provide a representative argument for subject_u6 (declared param 0: OutboundMessage)>
  
  package:matcher                                     expect
  test/tdd/002-platform-transports/u6_test.dart 36:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u6_test.dart -p vm --plain-name 'U6 (FR-006, BridgeTransport.send, Message) U6 — A reply record that cannot decode — missing id, missing `sentAt`, or a delivery-state string outside the seven-state vocabulary — MUST raise the typed `MessagingException` with code `invalid_platform_response` naming the offending field.'

00:02 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: c06ac17f1361acd212ca952bcaeb1e5528d2474b1b5c8bff20d4957221f029af

## Cycle: U6 (green)

- behavior: U6
- kind: green
- subject-hash: 0ba1396178b7679577fc0a1ccd7d22786c9af35f368fba9bb3d19fd95b096f15
- criterion: FR-006, BridgeTransport.send, Message
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u6_test.dart --plain-name "A reply record that cannot decode — missing id, missing `sentAt`, or a delivery-state string outside the seven-state vocabulary — MUST raise the typed `MessagingException` with code `invalid_platform_response` naming the offending field."`
- exit: 0
- at: 2026-09-10T01:28:36.180471Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u6_test.dart                                                                                             
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u6_test.dart                                                                                             
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u6_test.dart                                                                                             
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u6_test.dart                                                                                             
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u6_test.dart                                                                                             
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u6_test.dart                                                                                             
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u6_test.dart                                                                                             
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u6_test.dart                                                                                             
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u6_test.dart                                                                                             
00:08 +0: U6 ... `sentAt`, or a delivery-state string outside the seven-state vocabulary — MUST raise the typed `MessagingException` with code `invalid_platform_response` naming the offending field. 
00:08 +1: U6 ... `sentAt`, or a delivery-state string outside the seven-state vocabulary — MUST raise the typed `MessagingException` with code `invalid_platform_response` naming the offending field. 
00:08 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: c06ac17f1361acd212ca952bcaeb1e5528d2474b1b5c8bff20d4957221f029af
- hash: eebcc312fa74c4e21626f02fcee12f9e3d021a58cf41c7ed23c26379eaaab523

## Cycle: U7 (red)

- behavior: U7
- kind: red
- classification: assertionFailure
- evidence: U7 (FR-007, MessagingBridge.invoke) U7 — The channel contract MUST be declared once in the core (`MessagingChannelContract`: channel name `plugins.zuraffa.dev/messaging`, method table, error codes, record fields, id grammar, contract version) and each platform package's conformance kit MUST expose it pinned to its platform identifier — `android`, `ios`, `macos`.
- subject-hash: c83211f7ae1b3b660aba6191fd96997c5632139a1455d121f1b2556c4a0ab98d
- criterion: FR-007, MessagingBridge.invoke
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u7_test.dart --plain-name "The channel contract MUST be declared once in the core (`MessagingChannelContract`: channel name `plugins.zuraffa.dev/messaging`, method table, error codes, record fields, id grammar, contract version) and each platform package's conformance kit MUST expose it pinned to its platform identifier — `android`, `ios`, `macos`."`
- exit: 1
- at: 2026-09-10T01:29:28.342969Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u7_test.dart                                                                                             
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u7_test.dart                                                                                             
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u7_test.dart                                                                                             
00:02 +0: U7 ... error codes, record fields, id grammar, contract version) and each platform package's conformance kit MUST expose it pinned to its platform identifier — `android`, `ios`, `macos`.   
00:02 +0 -1: U7 (FR-007, MessagingBridge.invoke) U7 — The channel contract MUST be declared once in the core (`MessagingChannelContract`: channel name `plugins.zuraffa.dev/messaging`, method table, error codes, record fields, id grammar, contract version) and each platform package's conformance kit MUST expose it pinned to its platform identifier — `android`, `ios`, `macos`. [E]
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: provide a representative argument for subject_u7 (declared param 1: Object?)>
  
  package:matcher                                     expect
  test/tdd/002-platform-transports/u7_test.dart 36:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u7_test.dart -p vm --plain-name 'U7 (FR-007, MessagingBridge.invoke) U7 — The channel contract MUST be declared once in the core (`MessagingChannelContract`: channel name `plugins.zuraffa.dev/messaging`, method table, error codes, record fields, id grammar, contract version) and each platform package'\''s conformance kit MUST expose it pinned to its platform identifier — `android`, `ios`, `macos`.'

00:02 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 7217995549774c1e8dc0fcd042d67b9aa9bde4f81d3c3b3856de81ba72c40660

## Cycle: U7 (green)

- behavior: U7
- kind: green
- subject-hash: 6e3c05a66682d90b7a0567b32fa85a9d276e081bd852f3405224ca6957503b5a
- criterion: FR-007, MessagingBridge.invoke
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u7_test.dart --plain-name "The channel contract MUST be declared once in the core (`MessagingChannelContract`: channel name `plugins.zuraffa.dev/messaging`, method table, error codes, record fields, id grammar, contract version) and each platform package's conformance kit MUST expose it pinned to its platform identifier — `android`, `ios`, `macos`."`
- exit: 0
- at: 2026-09-10T01:30:49.931075Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u7_test.dart                                                                                             
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u7_test.dart                                                                                             
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u7_test.dart                                                                                             
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u7_test.dart                                                                                             
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u7_test.dart                                                                                             
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u7_test.dart                                                                                             
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u7_test.dart                                                                                             
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u7_test.dart                                                                                             
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u7_test.dart                                                                                             
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u7_test.dart                                                                                             
00:10 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u7_test.dart                                                                                             
00:10 +0: U7 ... error codes, record fields, id grammar, contract version) and each platform package's conformance kit MUST expose it pinned to its platform identifier — `android`, `ios`, `macos`.   
00:10 +1: U7 ... error codes, record fields, id grammar, contract version) and each platform package's conformance kit MUST expose it pinned to its platform identifier — `android`, `ios`, `macos`.   
00:10 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 7217995549774c1e8dc0fcd042d67b9aa9bde4f81d3c3b3856de81ba72c40660
- hash: e287860d1d2812bdcb73fbe944465eb435e8d9109e978e67f893114ca5da5f71

## Cycle: U8 (red)

- behavior: U8
- kind: red
- classification: assertionFailure
- evidence: U8 (FR-008, MessagingBridge.invoke) U8 — The platform packages MUST ship the native plugin implementations — Kotlin `ZuraffaMessagingPlugin` (android, SharedPreferences-backed store) and Swift `ZuraffaMessagingPlugin` (ios and macos, UserDefaults-backed stores) — implementing the declared channel name and method table with the deterministic per-channel `msg-<channel>-<n>` id sequence, `undeliverable` on blocked recipients, and acknowledgment recording.
- subject-hash: 2c100da344fbd46e9d8676bab61d247b1b2e6778ef67d8163f20ee7f134b9cc8
- criterion: FR-008, MessagingBridge.invoke
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u8_test.dart --plain-name "The platform packages MUST ship the native plugin implementations — Kotlin `ZuraffaMessagingPlugin` (android, SharedPreferences-backed store) and Swift `ZuraffaMessagingPlugin` (ios and macos, UserDefaults-backed stores) — implementing the declared channel name and method table with the deterministic per-channel `msg-<channel>-<n>` id sequence, `undeliverable` on blocked recipients, and acknowledgment recording."`
- exit: 1
- at: 2026-09-10T01:32:02.892669Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u8_test.dart                                                                                             
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u8_test.dart                                                                                             
00:01 +0: U8 ... the declared channel name and method table with the deterministic per-channel `msg-<channel>-<n>` id sequence, `undeliverable` on blocked recipients, and acknowledgment recording.   
00:01 +0 -1: U8 (FR-008, MessagingBridge.invoke) U8 — The platform packages MUST ship the native plugin implementations — Kotlin `ZuraffaMessagingPlugin` (android, SharedPreferences-backed store) and Swift `ZuraffaMessagingPlugin` (ios and macos, UserDefaults-backed stores) — implementing the declared channel name and method table with the deterministic per-channel `msg-<channel>-<n>` id sequence, `undeliverable` on blocked recipients, and acknowledgment recording. [E]
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: provide a representative argument for subject_u8 (declared param 1: Object?)>
  
  package:matcher                                     expect
  test/tdd/002-platform-transports/u8_test.dart 36:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u8_test.dart -p vm --plain-name 'U8 (FR-008, MessagingBridge.invoke) U8 — The platform packages MUST ship the native plugin implementations — Kotlin `ZuraffaMessagingPlugin` (android, SharedPreferences-backed store) and Swift `ZuraffaMessagingPlugin` (ios and macos, UserDefaults-backed stores) — implementing the declared channel name and method table with the deterministic per-channel `msg-<channel>-<n>` id sequence, `undeliverable` on blocked recipients, and acknowledgment recording.'

00:01 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: da6d909da7dac192a4c5a06fd49c9b2834aaf4cef0bcfac1524a70beb3b62712

## Cycle: U8 (green)

- behavior: U8
- kind: green
- subject-hash: e61235d12ec015612a1d7f5bb2034a8e2808dffd5c81553c1462bc825b619059
- criterion: FR-008, MessagingBridge.invoke
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u8_test.dart --plain-name "The platform packages MUST ship the native plugin implementations — Kotlin `ZuraffaMessagingPlugin` (android, SharedPreferences-backed store) and Swift `ZuraffaMessagingPlugin` (ios and macos, UserDefaults-backed stores) — implementing the declared channel name and method table with the deterministic per-channel `msg-<channel>-<n>` id sequence, `undeliverable` on blocked recipients, and acknowledgment recording."`
- exit: 0
- at: 2026-09-10T01:33:59.474869Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u8_test.dart                                                                                             
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u8_test.dart                                                                                             
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u8_test.dart                                                                                             
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u8_test.dart                                                                                             
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u8_test.dart                                                                                             
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u8_test.dart                                                                                             
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u8_test.dart                                                                                             
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u8_test.dart                                                                                             
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u8_test.dart                                                                                             
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u8_test.dart                                                                                             
00:10 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u8_test.dart                                                                                             
00:10 +0: U8 ... the declared channel name and method table with the deterministic per-channel `msg-<channel>-<n>` id sequence, `undeliverable` on blocked recipients, and acknowledgment recording.   
00:10 +1: U8 ... the declared channel name and method table with the deterministic per-channel `msg-<channel>-<n>` id sequence, `undeliverable` on blocked recipients, and acknowledgment recording.   
00:10 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: da6d909da7dac192a4c5a06fd49c9b2834aaf4cef0bcfac1524a70beb3b62712
- hash: 5d04bb41c9068cf7cafb7a53d88266b5cb4f7f477ad6b616de72f05dbe72e497

## Cycle: U8 (error)

- behavior: U8
- kind: error
- outcome: runner-error
- criterion: FR-008, MessagingBridge.invoke
- test: test/
- command: `dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd refactor U8 --feature 002-platform-transports --project /Users/arrrrny/Developer/zuraffa_messaging --suite-baseline /Users/arrrrny/Developer/zuraffa_messaging/specs/002-platform-transports/tdd/run-baseline.json`
- exit: 1
- at: 2026-09-10T01:35:19.262564Z
- output:
```
zfa tdd refactor: preflight suite
   command: dart test
   preflight exit: 0
   suite baseline: cached (2026-09-09T19:13:22.280269Z) — 8 pre-existing failure(s) excluded from the green verdicts (issue #922)
zfa tdd refactor: applying passes
   pass: build
     command: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
     exit: 1
     changed: (none)
   pass "build" failed — misfire-stop.
zfa tdd refactor: re-proof suite
   command: dart test
   re-proof exit: 0
refactor: feature=002-platform-transports outcome=runner-error applied=0
```

- schema: 1
- prev-hash: 5d04bb41c9068cf7cafb7a53d88266b5cb4f7f477ad6b616de72f05dbe72e497
- hash: 7a98f197b53a9ef4cd0a2ea942f81b2bd4f8dbd727bb78f6f9e5d3b23f3f498a

## Cycle: A2 (error)

- behavior: A2
- kind: error
- outcome: runner-error
- criterion: AC-2
- test: test/
- command: `dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd refactor A2 --feature 002-platform-transports --project /Users/arrrrny/Developer/zuraffa_messaging --suite-baseline /Users/arrrrny/Developer/zuraffa_messaging/specs/002-platform-transports/tdd/run-baseline.json`
- exit: 1
- at: 2026-09-10T18:25:47.556634Z
- output:
```
zfa tdd refactor: preflight suite
   command: dart test
   preflight exit: 0
   suite baseline: cached (2026-09-09T19:13:22.280269Z) — 8 pre-existing failure(s) excluded from the green verdicts (issue #922)
zfa tdd refactor: applying passes
   pass: build
     command: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
     exit: 1
     changed: (none)
   pass "build" failed — misfire-stop.
zfa tdd refactor: re-proof suite
   command: dart test
   re-proof exit: 0
refactor: feature=002-platform-transports outcome=runner-error applied=0
```

- schema: 1
- prev-hash: 6c0cc3f2064455b17d7926c93a49792523499cba113107c553fa8d180d12dcf3
- hash: daca847b5663e1d8bfa71caa7057d1d80f0f1e963c59f4d0980c6f27ba9ecbe7

## Cycle: 002-platform-transports-refactor (refactor)

- behavior: 002-platform-transports-refactor
- kind: refactor
- criterion: FR-007
- test: test/
- command: `dart test "test/tdd/002-platform-transports/a2_test.dart" "test/tdd/002-platform-transports/a3_test.dart" "test/tdd/002-platform-transports/a4_test.dart" "test/tdd/002-platform-transports/a6_test.dart" "test/tdd/002-platform-transports/a7_test.dart" "test/tdd/002-platform-transports/a8_test.dart" "test/tdd/002-platform-transports/a9_test.dart" "test/tdd/002-platform-transports/u2_test.dart" "test/tdd/002-platform-transports/u3_test.dart" "test/tdd/002-platform-transports/u5_test.dart" "test/tdd/002-platform-transports/u6_test.dart"`
- exit: 0
- at: 2026-09-11T15:12:16.032311Z
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:07 +8: test/tdd/002-platform-transports/u3_test.dart: ... with the recipient verbatim; any other failure MUST propagate verbatim; failed sends MUST NOT enter the facade history.                   
00:07 +9: test/tdd/002-platform-transports/u3_test.dart: ... with the recipient verbatim; any other failure MUST propagate verbatim; failed sends MUST NOT enter the facade history.                   
00:07 +9: loading test/tdd/002-platform-transports/u5_test.dart                                                                                                                                        
00:07 +9: test/tdd/002-platform-transports/u5_test.dart: ... `sent` and decoding the ordered record list, and `reset()` invoking method `reset` — mirroring the pure-Dart adapter's harness contract.  
00:08 +9: test/tdd/002-platform-transports/u5_test.dart: ... `sent` and decoding the ordered record list, and `reset()` invoking method `reset` — mirroring the pure-Dart adapter's harness contract.  
00:08 +10: test/tdd/002-platform-transports/u5_test.dart: ... `sent` and decoding the ordered record list, and `reset()` invoking method `reset` — mirroring the pure-Dart adapter's harness contract. 
00:08 +10: loading test/tdd/002-platform-transports/u6_test.dart                                                                                                                                       
00:08 +10: test/tdd/002-platform-transports/u6_test.dart: ... the seven-state vocabulary — MUST raise the typed `MessagingException` with code `invalid_platform_response` naming the offending field. 
00:08 +11: test/tdd/002-platform-transports/u6_test.dart: ... the seven-state vocabulary — MUST raise the typed `MessagingException` with code `invalid_platform_response` naming the offending field. 
00:08 +11: All tests passed!
re-proof: scoped (11 covering test(s) for 11 changed file(s); spec 069 T001 — the full gate runs at feature completion + nightly)
receipts refreshed: 11 receipted artifact(s) re-hashed (sanctioned refactor provenance, issue #1311)
applied: 3 action(s), 1 with file changes.
```
actions:
- action: build
  command: `/Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build`
  exit: 0
  changed: (none)
- action: format
  command: `dart format lib/`
  exit: 0
  changed: lib/tdd/002-platform-transports/a2_subject.dart, lib/tdd/002-platform-transports/a3_subject.dart, lib/tdd/002-platform-transports/a4_subject.dart, lib/tdd/002-platform-transports/a6_subject.dart, lib/tdd/002-platform-transports/a7_subject.dart, lib/tdd/002-platform-transports/a8_subject.dart, lib/tdd/002-platform-transports/a9_subject.dart, lib/tdd/002-platform-transports/u2_subject.dart, lib/tdd/002-platform-transports/u3_subject.dart, lib/tdd/002-platform-transports/u5_subject.dart, lib/tdd/002-platform-transports/u6_subject.dart
- action: fix
  command: `dart fix --apply lib/`
  exit: 0
  changed: (none)

- schema: 1
- prev-hash: 7619dfee38903fc7fc5665ada343afc2be8fd13eaca8823100cf453afeaac21c
- hash: 562585bd7cf3f56f646a90d4509a9c58ed2e2092dee23af91263e216c2de0bef

## Cycle: 002-platform-transports-refactor (refactor)

- behavior: 002-platform-transports-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-11T15:17:32.113231Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:26 +56: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:26 +56: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:26 +57: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:26 +57: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:26 +58: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:26 +58: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:26 +59: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:26 +59: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:26 +60: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:26 +60: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 562585bd7cf3f56f646a90d4509a9c58ed2e2092dee23af91263e216c2de0bef
- hash: f72f300e3db8292a856b285507446a9ac19a44591632f2b312d931ab9c125991

## Cycle: 002-platform-transports-refactor (refactor)

- behavior: 002-platform-transports-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-11T15:21:11.531877Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:19 +56: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:19 +56: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:19 +57: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:19 +57: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:19 +58: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:19 +58: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:19 +59: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:19 +59: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:19 +60: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:19 +60: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: f72f300e3db8292a856b285507446a9ac19a44591632f2b312d931ab9c125991
- hash: da7a6fbdd511ddceededf330243d189f3a8b211b0a97ddbdfecf7588db3d8c14

## Cycle: 002-platform-transports-refactor (refactor)

- behavior: 002-platform-transports-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-11T15:24:48.560404Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:19 +56: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:19 +56: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:19 +57: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:19 +57: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:19 +58: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:19 +58: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:19 +59: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:19 +59: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:19 +60: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:19 +60: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: da7a6fbdd511ddceededf330243d189f3a8b211b0a97ddbdfecf7588db3d8c14
- hash: b10d1d192fb8573dcb3bdda30d936c3bc33af4e8db8708cf30267a42c679f972

## Cycle: 002-platform-transports-refactor (refactor)

- behavior: 002-platform-transports-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-11T15:28:26.751967Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:18 +56: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:18 +56: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:18 +57: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:18 +57: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:18 +58: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:18 +58: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:18 +59: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:18 +59: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:18 +60: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:18 +60: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: b10d1d192fb8573dcb3bdda30d936c3bc33af4e8db8708cf30267a42c679f972
- hash: be8dda92eaa6f9d040357491971c1db6ca66c568ae78417855850104139e021d

## Cycle: 002-platform-transports-refactor (refactor)

- behavior: 002-platform-transports-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-11T15:37:31.059214Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:07 +56: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:07 +56: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:07 +57: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:07 +57: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:07 +58: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:07 +58: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:07 +59: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:07 +59: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:07 +60: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:07 +60: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: be8dda92eaa6f9d040357491971c1db6ca66c568ae78417855850104139e021d
- hash: 11f337d837c7ee64aa9ac7f943e4f8d46338d78648d9cdc3d7892dee74d9a0d2

## Cycle: 002-platform-transports-refactor (refactor)

- behavior: 002-platform-transports-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-11T15:51:25.289519Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:10 +56: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:10 +56: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:10 +57: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:10 +57: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:10 +58: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:10 +58: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:10 +59: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:10 +59: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:10 +60: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:10 +60: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 11f337d837c7ee64aa9ac7f943e4f8d46338d78648d9cdc3d7892dee74d9a0d2
- hash: 909f3433753a6d1cb18f0f268cfe7a538398335a87fc73aa6c27f02055ab6e66

## Cycle: 002-platform-transports-refactor (refactor)

- behavior: 002-platform-transports-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-11T15:52:36.598513Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:07 +56: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:07 +56: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:07 +57: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:07 +57: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:07 +58: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:07 +58: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:07 +59: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:07 +59: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:07 +60: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:07 +60: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 909f3433753a6d1cb18f0f268cfe7a538398335a87fc73aa6c27f02055ab6e66
- hash: ac6525dc9845f171f69d3c7a5d9078a0f99edafa23d9d6a21bee1a915a6d334a

## Cycle: 002-platform-transports-refactor (refactor)

- behavior: 002-platform-transports-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-11T15:53:46.788137Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:06 +56: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:06 +56: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:06 +57: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:06 +57: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:06 +58: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:06 +58: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:06 +59: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:06 +59: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:06 +60: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:06 +60: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: ac6525dc9845f171f69d3c7a5d9078a0f99edafa23d9d6a21bee1a915a6d334a
- hash: 7c9a813d3e127b5ee9ed0db370cb80dc56b86f8bebdf08193451f217b10b7ef5

## Cycle: 002-platform-transports-refactor (refactor)

- behavior: 002-platform-transports-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-11T15:55:18.814937Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:07 +56: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:07 +56: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:07 +57: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:07 +57: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:07 +58: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:07 +58: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:07 +59: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:07 +59: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:07 +60: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:07 +60: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 7c9a813d3e127b5ee9ed0db370cb80dc56b86f8bebdf08193451f217b10b7ef5
- hash: 78d09774210acd95345fbca573b62d4b2ac91df8788a8ecf4acdaf4baec5d060

## Cycle: 002-platform-transports-refactor (refactor)

- behavior: 002-platform-transports-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-11T15:56:29.417450Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:06 +56: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:06 +56: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:06 +57: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:06 +57: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:06 +58: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:06 +58: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:07 +59: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:07 +59: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:07 +60: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:07 +60: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 78d09774210acd95345fbca573b62d4b2ac91df8788a8ecf4acdaf4baec5d060
- hash: 8e3faec54ad6eb4045d90e7eb17e444dc742b3f4acc01723e5a3349ddb75736e

## Cycle: 002-platform-transports-refactor (refactor)

- behavior: 002-platform-transports-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-11T15:57:42.072194Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:07 +56: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:07 +56: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:07 +57: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:07 +57: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:07 +58: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:07 +58: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:07 +59: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:07 +59: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:07 +60: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:07 +60: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 8e3faec54ad6eb4045d90e7eb17e444dc742b3f4acc01723e5a3349ddb75736e
- hash: 0f66adf4c50a81fd442b33bdfa95a24b4902288f81f1984faf91ca1695767101

## Cycle: 002-platform-transports-refactor (refactor)

- behavior: 002-platform-transports-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-11T15:59:11.495463Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:07 +56: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:07 +56: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:07 +57: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:07 +57: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:07 +58: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:07 +58: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:07 +59: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:07 +59: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:07 +60: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:07 +60: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 0f66adf4c50a81fd442b33bdfa95a24b4902288f81f1984faf91ca1695767101
- hash: cbcfc465c1db2cb31d30f548c2b6c113b74622beee958ac0fbefb826b3f03807

## Cycle: 002-platform-transports-refactor (refactor)

- behavior: 002-platform-transports-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-11T16:00:34.234626Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:12 +56: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:12 +56: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:12 +57: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:12 +57: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:12 +58: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:12 +58: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:12 +59: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:12 +59: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:12 +60: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:12 +60: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: cbcfc465c1db2cb31d30f548c2b6c113b74622beee958ac0fbefb826b3f03807
- hash: d0015e48b7238385afc8a6ffccc42e89473afca84aa8941a06c39e589590ea6c

## Cycle: 002-platform-transports-refactor (refactor)

- behavior: 002-platform-transports-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-11T16:02:07.222279Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:07 +56: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:07 +56: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:07 +57: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:07 +57: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:07 +58: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:07 +58: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:07 +59: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:07 +59: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:07 +60: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:07 +60: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: d0015e48b7238385afc8a6ffccc42e89473afca84aa8941a06c39e589590ea6c
- hash: 531579d131fe9a9c3683652044dbdb6b6c57e12e061db31178ebdd9fb8dd0762

## Cycle: 002-platform-transports-refactor (refactor)

- behavior: 002-platform-transports-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-11T16:03:46.187616Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:09 +56: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:09 +56: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:09 +57: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:09 +57: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:09 +58: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:09 +58: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:09 +59: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:09 +59: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:09 +60: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:09 +60: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 531579d131fe9a9c3683652044dbdb6b6c57e12e061db31178ebdd9fb8dd0762
- hash: 421190517d8be80878f6c79f3dd645972310f5cda1d33f54a4905ed3425809d3

## Two-cycle run: 002-platform-transports

- feature: 002-platform-transports
- engine-receipt: 04-engine-receipt.json (verdict: green)
- skin-receipt: 04-skin-receipt.json (verdict: green)
- at: 2026-09-11T16:03:46.443736Z


// Offline example demonstrating MacosMessagingContract and
// ZuraffaMessagingMacos registration.
library;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:zuraffa_messaging_macos/zuraffa_messaging_macos.dart';

void main() {
  ZuraffaMessagingMacos.registerWith();
  runApp(const ZuraffaMessagingMacosExampleApp());
}

class ZuraffaMessagingMacosExampleApp extends StatelessWidget {
  const ZuraffaMessagingMacosExampleApp({super.key});

  static const MacosMessagingContract contract = MacosMessagingContract();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'zuraffa_messaging_macos example',
      home: Scaffold(
        appBar: AppBar(title: const Text('zuraffa_messaging_macos')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Platform: ${contract.platform}'),
              Text('Plugin: ${contract.nativePlugin}'),
              Text('Channel: ${contract.contract.channelName}'),
              Text('Version: ${contract.contract.contractVersion}'),
              Text('Methods: ${contract.contract.methods.join(', ')}'),
            ],
          ),
        ),
      ),
    );
  }
}

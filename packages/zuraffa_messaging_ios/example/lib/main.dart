// Offline example demonstrating IosMessagingContract and
// ZuraffaMessagingIos registration.
library;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:zuraffa_messaging_ios/zuraffa_messaging_ios.dart';

void main() {
  ZuraffaMessagingIos.registerWith();
  runApp(const ZuraffaMessagingIosExampleApp());
}

class ZuraffaMessagingIosExampleApp extends StatelessWidget {
  const ZuraffaMessagingIosExampleApp({super.key});

  static const IosMessagingContract contract = IosMessagingContract();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'zuraffa_messaging_ios example',
      home: Scaffold(
        appBar: AppBar(title: const Text('zuraffa_messaging_ios')),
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

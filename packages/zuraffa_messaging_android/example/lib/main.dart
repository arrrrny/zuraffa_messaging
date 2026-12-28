// Offline example demonstrating AndroidMessagingContract and
// ZuraffaMessagingAndroid registration.
library;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:zuraffa_messaging_android/zuraffa_messaging_android.dart';

void main() {
  ZuraffaMessagingAndroid.registerWith();
  runApp(const ZuraffaMessagingAndroidExampleApp());
}

class ZuraffaMessagingAndroidExampleApp extends StatelessWidget {
  const ZuraffaMessagingAndroidExampleApp({super.key});

  static const AndroidMessagingContract contract = AndroidMessagingContract();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'zuraffa_messaging_android example',
      home: Scaffold(
        appBar: AppBar(title: const Text('zuraffa_messaging_android')),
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

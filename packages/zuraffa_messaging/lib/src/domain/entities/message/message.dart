import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../enums/index.dart';

part 'message.zorphy.dart';

/// Message entity
@ZorphyEntity(principalKey: #id)
abstract class $Message {
  String get id;
  String get senderId;
  String get recipientId;
  String get subject;
  String get body;
  int get sentAt;
  MessageDeliveryState get state;
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Message _$MessageFromJson(Map<String, dynamic> json) =>
    $checkedCreate('Message', json, ($checkedConvert) {
      final val = Message(
        id: $checkedConvert('id', (v) => v as String),
        senderId: $checkedConvert('senderId', (v) => v as String),
        recipientId: $checkedConvert('recipientId', (v) => v as String),
        subject: $checkedConvert('subject', (v) => v as String),
        body: $checkedConvert('body', (v) => v as String),
        sentAt: $checkedConvert('sentAt', (v) => (v as num).toInt()),
        state: $checkedConvert(
          'state',
          (v) => $enumDecode(_$MessageDeliveryStateEnumMap, v),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MessageToJson(Message instance) => <String, dynamic>{
  'id': instance.id,
  'senderId': instance.senderId,
  'recipientId': instance.recipientId,
  'subject': instance.subject,
  'body': instance.body,
  'sentAt': instance.sentAt,
  'state': _$MessageDeliveryStateEnumMap[instance.state]!,
};

const _$MessageDeliveryStateEnumMap = {
  MessageDeliveryState.queued: 'queued',
  MessageDeliveryState.sending: 'sending',
  MessageDeliveryState.sent: 'sent',
  MessageDeliveryState.delivered: 'delivered',
  MessageDeliveryState.read: 'read',
  MessageDeliveryState.failed: 'failed',
  MessageDeliveryState.cancelled: 'cancelled',
};

import 'package:flutter_test/flutter_test.dart';
import 'package:chat_file_flutter/models/message.dart';
import 'package:chat_file_flutter/models/contact.dart';

void main() {
  group('Message Model Tests', () {
    test('Message creation', () {
      final message = Message(
        id: '1',
        senderId: 'user1',
        receiverId: 'user2',
        content: 'Hello',
        type: MessageType.text,
        timestamp: DateTime.now(),
      );

      expect(message.id, '1');
      expect(message.senderId, 'user1');
      expect(message.receiverId, 'user2');
      expect(message.content, 'Hello');
      expect(message.type, MessageType.text);
    });

    test('Message to JSON conversion', () {
      final message = Message(
        id: '1',
        senderId: 'user1',
        receiverId: 'user2',
        content: 'Hello',
        type: MessageType.text,
        timestamp: DateTime(2025, 10, 29),
      );

      final json = message.toJson();
      expect(json['id'], '1');
      expect(json['content'], 'Hello');
      expect(json['type'], 'text');
    });

    test('Message from JSON creation', () {
      final json = {
        'id': '1',
        'senderId': 'user1',
        'receiverId': 'user2',
        'content': 'Hello',
        'type': 'text',
        'timestamp': '2025-10-29T00:00:00.000',
      };

      final message = Message.fromJson(json);
      expect(message.id, '1');
      expect(message.content, 'Hello');
      expect(message.type, MessageType.text);
    });
  });

  group('Contact Model Tests', () {
    test('Contact creation', () {
      final contact = Contact(
        id: '1',
        name: '张三',
        isOnline: true,
        lastMessage: '你好',
        lastMessageTime: DateTime.now(),
      );

      expect(contact.id, '1');
      expect(contact.name, '张三');
      expect(contact.isOnline, true);
      expect(contact.lastMessage, '你好');
    });

    test('Contact to JSON conversion', () {
      final contact = Contact(
        id: '1',
        name: '张三',
        isOnline: true,
        lastMessage: '你好',
        lastMessageTime: DateTime(2025, 10, 29),
      );

      final json = contact.toJson();
      expect(json['id'], '1');
      expect(json['name'], '张三');
      expect(json['isOnline'], true);
    });
  });
}
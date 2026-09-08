import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:qahwa/feature/chats/data/model/message_model.dart';
import 'package:qahwa/feature/chats/domain/repo/group_chats_data_source_interface.dart';
import 'package:qahwa/feature/chats/domain/entity/message_entity.dart';

@Injectable(as: GroupChatsDataSourceInterface)
class GroupChatsDataSourceImpl implements GroupChatsDataSourceInterface {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  GroupChatsDataSourceImpl({required this.firestore, required this.auth});

  DocumentReference<Map<String, dynamic>> _groupReference(String groupChatId) {
    return firestore.collection('groupChat').doc(groupChatId);
  }

  CollectionReference<Map<String, dynamic>> _messagesReference(
    String groupChatId,
  ) {
    return _groupReference(groupChatId).collection('messages');
  }

  @override
  Future<void> sendGroupMessage(String groupChatId, String message) async {
    final user = auth.currentUser;

    if (user == null) {
      throw Exception('User is not authenticated');
    }

    final groupRef = _groupReference(groupChatId);
    final messagesRef = _messagesReference(groupChatId);

    final messageRef = messagesRef.doc();

    await messageRef.set({
      'senderId': user.uid,
      'senderName': user.displayName ?? '',
      'text': message,
      'type': 'text',
      'timestamp': FieldValue.serverTimestamp(),
      'readBy': [user.uid],
    });

    await groupRef.update({
      'lastMessage': message,
      'lastMessageSender': user.uid,
      'lastMessageTime': FieldValue.serverTimestamp(),
    });
  }

  @override
  Stream<List<MessageEntity>> getGroupMessages(String groupChatId) {
    return _messagesReference(
      groupChatId,
    ).orderBy('timestamp', descending: false).snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => MessageModel.fromFirestore(doc))
          .toList();
    });
  }

  @override
  Future<bool> markMessageAsRead(String groupChatId, String messageId) async {
    final user = auth.currentUser;

    if (user == null) {
      return false;
    }

    await _messagesReference(groupChatId).doc(messageId).update({
      'readBy': FieldValue.arrayUnion([user.uid]),
    });

    return true;
  }

  @override
  Stream<Map<String, bool>> getReadStatus(
    String groupChatId,
    String messageId,
  ) {
    final messageRef = _messagesReference(groupChatId).doc(messageId);

    final groupRef = _groupReference(groupChatId);

    return messageRef.snapshots().asyncMap((messageSnapshot) async {
      final messageData = messageSnapshot.data();

      if (messageData == null) {
        return {};
      }

      final readBy = List<String>.from(messageData['readBy'] ?? []);

      final groupSnapshot = await groupRef.get();

      final groupData = groupSnapshot.data();

      if (groupData == null) {
        return {};
      }

      final members = List<String>.from(groupData['members'] ?? []);

      return {
        for (final memberId in members) memberId: readBy.contains(memberId),
      };
    });
  }

  @override
  Future<void> deleteMessage(String groupChatId, String messageId) async {
    await _messagesReference(groupChatId).doc(messageId).delete();
  }
}

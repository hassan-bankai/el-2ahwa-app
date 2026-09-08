import 'package:qahwa/feature/chats/domain/entity/message_entity.dart';

abstract interface class GroupChatsDataSourceInterface {
  Future<void> sendGroupMessage(String groupChatId, String message);

  Stream<List<MessageEntity>> getGroupMessages(String groupChatId);

  Future<bool> markMessageAsRead(String groupChatId, String messageId);

  Stream<Map<String, bool>> getReadStatus(String groupChatId, String messageId);

  Future<void> deleteMessage(String groupChatId, String messageId);
}

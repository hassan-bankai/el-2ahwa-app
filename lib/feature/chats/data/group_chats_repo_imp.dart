import 'package:injectable/injectable.dart';
import 'package:qahwa/feature/chats/domain/repo/group_chats_data_source_interface.dart';
import 'package:qahwa/feature/chats/domain/repo/group_chats_repo_interface.dart';
import 'package:qahwa/feature/chats/domain/entity/message_entity.dart';

@Injectable(as: GroupChatsRepoInterface)
class GroupChatsRepoImpl implements GroupChatsRepoInterface {
  final GroupChatsDataSourceInterface dataSource;

  GroupChatsRepoImpl({required this.dataSource});

  @override
  Future<void> sendGroupMessage(String groupChatId, String message) {
    return dataSource.sendGroupMessage(groupChatId, message);
  }

  @override
  Stream<List<MessageEntity>> getGroupMessages(String groupChatId) {
    return dataSource.getGroupMessages(groupChatId);
  }

  @override
  Future<bool> markMessageAsRead(String groupChatId, String messageId) {
    return dataSource.markMessageAsRead(groupChatId, messageId);
  }

  @override
  Stream<Map<String, bool>> getReadStatus(
    String groupChatId,
    String messageId,
  ) {
    return dataSource.getReadStatus(groupChatId, messageId);
  }

  @override
  Future<void> deleteMessage(String groupChatId, String messageId) {
    return dataSource.deleteMessage(groupChatId, messageId);
  }
}

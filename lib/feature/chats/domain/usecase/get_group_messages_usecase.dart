import 'package:injectable/injectable.dart';
import 'package:qahwa/feature/chats/domain/entity/message_entity.dart';
import 'package:qahwa/feature/chats/domain/repo/group_chats_repo_interface.dart';

@injectable
class GetGroupMessagesUseCase {
  final GroupChatsRepoInterface repository;

  GetGroupMessagesUseCase({required this.repository});

  Stream<List<MessageEntity>> invoke(String groupChatId) {
    return repository.getGroupMessages(groupChatId);
  }
}

import 'package:injectable/injectable.dart';
import 'package:qahwa/feature/chats/domain/repo/group_chats_repo_interface.dart';

@injectable
class DeleteMessageUseCase {
  final GroupChatsRepoInterface repository;

  DeleteMessageUseCase({required this.repository});

  Future<void> invoke(String groupChatId, String messageId) {
    return repository.deleteMessage(groupChatId, messageId);
  }
}

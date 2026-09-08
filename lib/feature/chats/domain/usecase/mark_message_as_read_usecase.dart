import 'package:injectable/injectable.dart';
import 'package:qahwa/feature/chats/domain/repo/group_chats_repo_interface.dart';

@injectable
class MarkMessageAsReadUseCase {
  final GroupChatsRepoInterface repository;

  MarkMessageAsReadUseCase({required this.repository});

  Future<bool> invoke(String groupChatId, String messageId) {
    return repository.markMessageAsRead(groupChatId, messageId);
  }
}

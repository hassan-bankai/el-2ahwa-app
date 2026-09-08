import 'package:injectable/injectable.dart';
import 'package:qahwa/feature/chats/domain/repo/group_chats_repo_interface.dart';

@injectable
class SendGroupMessageUseCase {
  final GroupChatsRepoInterface repository;

  SendGroupMessageUseCase({required this.repository});

  Future<void> invoke(String groupChatId, String message) {
    return repository.sendGroupMessage(groupChatId, message);
  }
}

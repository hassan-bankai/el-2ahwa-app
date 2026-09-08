import 'package:injectable/injectable.dart';
import 'package:qahwa/feature/chats/domain/repo/group_chats_repo_interface.dart';

@injectable
class GetReadStatusUseCase {
  final GroupChatsRepoInterface repository;

  GetReadStatusUseCase({required this.repository});

  Stream<Map<String, bool>> invoke(String groupChatId, String messageId) {
    return repository.getReadStatus(groupChatId, messageId);
  }
}

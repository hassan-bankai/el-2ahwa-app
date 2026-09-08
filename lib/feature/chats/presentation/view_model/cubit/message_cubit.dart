import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:qahwa/core/network/firebase/firebase_auth_service.dart';
import 'package:qahwa/feature/chats/domain/entity/message_entity.dart';
import 'package:qahwa/feature/chats/domain/usecase/get_group_messages_usecase.dart';
import 'package:qahwa/feature/chats/domain/usecase/send_group_message_usecase.dart';

part 'message_state.dart';
part 'message_intents.dart';

@injectable
class MessageCubit extends Cubit<MessageState> {
  final GetGroupMessagesUseCase getGroupMessagesUseCase;
  final SendGroupMessageUseCase sendGroupMessageUseCase;
  final FirebaseAuthService firebaseAuthService;

  StreamSubscription<List<MessageEntity>>? _messagesSubscription;

  List<MessageEntity> _messages = [];

  bool _showEmojiPicker = false;

  MessageCubit({
    required this.getGroupMessagesUseCase,
    required this.sendGroupMessageUseCase,
    required this.firebaseAuthService,
  }) : super(const MessageInitial());

  String? get currentUserId {
    return firebaseAuthService.currentUser?.uid;
  }

  Future<void> onIntent(MessageIntent intent) async {
    switch (intent) {
      case GetMessagesIntent():
        _getMessages(intent);

      case SendMessageIntent():
        await _sendMessage(intent);

      case ToggleEmojiPickerIntent():
        _toggleEmojiPicker();

      case HideEmojiPickerIntent():
        _hideEmojiPicker();
    }
  }

  void _getMessages(GetMessagesIntent intent) {
    _messagesSubscription?.cancel();

    emit(const MessageLoading());

    _messagesSubscription = getGroupMessagesUseCase
        .invoke(intent.groupChatId)
        .listen(
          (messages) {
            _messages = messages;

            emit(
              MessageSuccess(
                messages: _messages,
                showEmojiPicker: _showEmojiPicker,
              ),
            );
          },
          onError: (error) {
            emit(MessageError(message: error.toString()));
          },
        );
  }

  Future<void> _sendMessage(SendMessageIntent intent) async {
    final message = intent.message.trim();

    if (message.isEmpty) {
      return;
    }

    try {
      await sendGroupMessageUseCase.invoke(intent.groupChatId, message);
    } catch (e) {
      emit(MessageError(message: e.toString()));
    }
  }

  void _toggleEmojiPicker() {
    _showEmojiPicker = !_showEmojiPicker;

    emit(
      MessageSuccess(messages: _messages, showEmojiPicker: _showEmojiPicker),
    );
  }

  void _hideEmojiPicker() {
    _showEmojiPicker = false;

    emit(MessageSuccess(messages: _messages, showEmojiPicker: false));
  }

  @override
  Future<void> close() {
    _messagesSubscription?.cancel();
    return super.close();
  }
}

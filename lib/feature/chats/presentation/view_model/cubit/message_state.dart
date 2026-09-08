part of 'message_cubit.dart';

sealed class MessageState extends Equatable {
  const MessageState();

  @override
  List<Object?> get props => [];
}

class MessageInitial extends MessageState {
  const MessageInitial();
}

class MessageLoading extends MessageState {
  const MessageLoading();
}

class MessageSuccess extends MessageState {
  final List<MessageEntity> messages;
  final bool showEmojiPicker;

  const MessageSuccess({
    this.messages = const [],
    this.showEmojiPicker = false,
  });

  MessageSuccess copyWith({
    List<MessageEntity>? messages,
    bool? showEmojiPicker,
  }) {
    return MessageSuccess(
      messages: messages ?? this.messages,
      showEmojiPicker: showEmojiPicker ?? this.showEmojiPicker,
    );
  }

  @override
  List<Object?> get props => [messages, showEmojiPicker];
}

class MessageError extends MessageState {
  final String message;

  const MessageError({required this.message});

  @override
  List<Object?> get props => [message];
}

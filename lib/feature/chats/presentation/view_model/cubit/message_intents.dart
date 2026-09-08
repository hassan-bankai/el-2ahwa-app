part of 'message_cubit.dart';

sealed class MessageIntent {
  const MessageIntent();
}

class GetMessagesIntent extends MessageIntent {
  final String groupChatId;

  const GetMessagesIntent({required this.groupChatId});
}

class SendMessageIntent extends MessageIntent {
  final String groupChatId;
  final String message;

  const SendMessageIntent({required this.groupChatId, required this.message});
}

class ToggleEmojiPickerIntent extends MessageIntent {
  const ToggleEmojiPickerIntent();
}

class HideEmojiPickerIntent extends MessageIntent {
  const HideEmojiPickerIntent();
}

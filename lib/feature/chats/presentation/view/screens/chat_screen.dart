import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qahwa/core/routing/app_routes.dart';
import 'package:qahwa/feature/chats/presentation/view/widgets/chat_app_bar.dart';
import 'package:qahwa/feature/chats/presentation/view/widgets/chat_text_form_field.dart';
import 'package:qahwa/feature/chats/presentation/view/widgets/message_bubble.dart';
import 'package:qahwa/feature/chats/presentation/view_model/cubit/message_cubit.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController messageController = TextEditingController();

  final String groupChatId = 'mrCwNDSmuZCDCs34b9Ns';

  @override
  void initState() {
    super.initState();

    context.read<MessageCubit>().onIntent(
      GetMessagesIntent(groupChatId: groupChatId),
    );
  }

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final message = messageController.text.trim();

    if (message.isEmpty) {
      return;
    }

    context.read<MessageCubit>().onIntent(
      SendMessageIntent(groupChatId: groupChatId, message: message),
    );

    messageController.clear();
  }

  void _addEmoji(Emoji emoji) {
    final text = messageController.text;

    final selection = messageController.selection;

    final start = selection.start >= 0 ? selection.start : text.length;

    final end = selection.end >= 0 ? selection.end : text.length;

    final newText = text.replaceRange(start, end, emoji.emoji);

    messageController.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: start + emoji.emoji.length),
    );
  }

  String _formatMessageTime(DateTime dateTime) {
    final hour = dateTime.hour;
    final minute = dateTime.minute;

    final period = hour >= 12 ? 'م' : 'ص';

    final formattedHour = hour % 12 == 0 ? 12 : hour % 12;

    final formattedMinute = minute.toString().padLeft(2, '0');

    return '$formattedHour:$formattedMinute $period';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: chatAppBar(
        imageUrl: '',
        arrowLeftOnTap: () {
          Navigator.pushReplacementNamed(context, AppRoutes.chatRoute);
        },
        title: 'صفطاوي',
        status: 'متصل الآن',
        settingsOnTap: () {},
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<MessageCubit, MessageState>(
              builder: (context, state) {
                if (state is MessageLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is MessageError) {
                  return Center(
                    child: Text(
                      state.message,
                      textDirection: TextDirection.rtl,
                    ),
                  );
                }

                if (state is MessageSuccess) {
                  final messages = state.messages;

                  if (messages.isEmpty) {
                    return const Center(
                      child: Text(
                        'مفيش رسائل لسه',
                        textDirection: TextDirection.rtl,
                      ),
                    );
                  }

                  final currentUserId = context
                      .read<MessageCubit>()
                      .currentUserId;

                  return ListView.builder(
                    reverse: true,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final message = messages[index];

                      final isMe = message.senderId == currentUserId;

                      return MessageBubble(
                        message: message.text,
                        time: _formatMessageTime(message.timestamp),
                        isMe: isMe,
                        isRead: message.readBy.isNotEmpty,
                      );
                    },
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ),

          ChatTextFormField(
            controller: messageController,
            sendOnTap: _sendMessage,
            emojiOnTap: () {
              context.read<MessageCubit>().onIntent(
                const ToggleEmojiPickerIntent(),
              );
            },
            gameOnTap: () {},
          ),

          BlocBuilder<MessageCubit, MessageState>(
            builder: (context, state) {
              if (state is! MessageSuccess) {
                return const SizedBox.shrink();
              }

              if (!state.showEmojiPicker) {
                return const SizedBox.shrink();
              }

              return SizedBox(
                height: 300,
                child: EmojiPicker(
                  onEmojiSelected: (category, emoji) {
                    _addEmoji(emoji);
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

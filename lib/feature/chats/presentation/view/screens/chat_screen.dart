import 'package:flutter/material.dart';
import 'package:qahwa/core/routing/app_routes.dart';
import 'package:qahwa/feature/chats/presentation/view/widgets/chat_app_bar.dart';

import 'package:qahwa/feature/chats/presentation/view/widgets/chat_text_form_field.dart';
import 'package:qahwa/feature/chats/presentation/view/widgets/message_bubble.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: chatAppBar(
        imageUrl: '',
        arrowLeftOnTap: () {
          Navigator.pushReplacementNamed(context, AppRoutes.chatRoute);
        },
        title: 'صفطاوي',
        status: 'متصل الان',
        settingsOnTap: () {},
      ),
      body: Column(
        mainAxisAlignment: .end,
        children: [
          Expanded(
            child: ListView(
              reverse: true,
              padding: const EdgeInsets.symmetric(vertical: 12),
              children: const [
                MessageBubble(
                  message: 'عامل ايه يا صفطاوي؟',
                  time: '8:20 م',
                  isMe: true,
                ),

                MessageBubble(
                  message: 'الحمد لله تمام يا صاحبي',
                  time: '8:21 م',
                  isMe: false,
                ),

                MessageBubble(
                  message: 'الدومينو جاهز؟ 😂',
                  time: '8:21 م',
                  isMe: true,
                  isRead: true,
                ),

                MessageBubble(
                  message: 'تمام يا معلم',
                  time: '8:22 م',
                  isMe: false,
                ),

                MessageBubble(
                  message: 'الدومينو جاهز؟ 😂',
                  time: '8:21 م',
                  isMe: true,
                  isRead: true,
                ),

                MessageBubble(
                  message: 'تمام يا معلم',
                  time: '8:22 م',
                  isMe: false,
                ),

                MessageBubble(
                  message: 'عامل ايه يا صفطاوي؟',
                  time: '8:20 م',
                  isMe: true,
                ),

                MessageBubble(
                  message: 'الحمد لله تمام يا صاحبي',
                  time: '8:21 م',
                  isMe: false,
                ),

                MessageBubble(
                  message: 'الدومينو جاهز؟ 😂',
                  time: '8:21 م',
                  isMe: true,
                  isRead: true,
                ),

                MessageBubble(
                  message: 'تمام يا معلم',
                  time: '8:22 م',
                  isMe: false,
                ),
              ],
            ),
          ),

          ChatTextFormField(),
        ],
      ),
    );
  }
}

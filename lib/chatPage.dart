
import 'package:flutter/material.dart';

class ChatsPage extends StatelessWidget {
  const ChatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        ChatTile(
          letter: 'А',
          name: 'Алексей',
          message: 'Привет! Как дела?',
          time: '12:30',
        ),
        ChatTile(
          letter: 'F',
          name: 'Flutter Group',
          message: 'Новое задание',
          time: '11:15',
        ),
        ChatTile(
          letter: 'М',
          name: 'Мама',
          message: 'Позвони мне',
          time: '10:02',
        ),
        ChatTile(
          letter: 'T',
          name: 'Telegram',
          message: 'Обновление приложения',
          time: 'Вчера',
        ),
      ],
    );
  }
}

class ChatTile extends StatelessWidget {
  final String letter;
  final String name;
  final String message;
  final String time;

  const ChatTile({
    super.key,
    required this.letter,
    required this.name,
    required this.message,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: const Color(0xFF2AABEE),
        child: Text(
          letter,
          style: const TextStyle(color: Colors.white),
        ),
      ),
      title: Text(
        name,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(message),
      trailing: Text(time),
    );
  }
}

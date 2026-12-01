
import 'package:flutter/material.dart';

class CallPage extends StatelessWidget {
  const CallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        CallTile(
          letter: 'М',
          name: 'Мама',
          date: 'Сегодня',
          icon: Icons.call_received,
        ),
        CallTile(
          letter: 'А',
          name: 'Алексей',
          date: 'Вчера',
          icon: Icons.call_made,
        ),
        CallTile(
          letter: 'М',
          name: 'Мария',
          date: '20 мая',
          icon: Icons.call_received,
        ),
      ],
    );
  }
}

class CallTile extends StatelessWidget {
  final String letter;
  final String name;
  final String date;
  final IconData icon;

  const CallTile({
    super.key,
    required this.letter,
    required this.name,
    required this.date,
    required this.icon,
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
      title: Text(name),
      subtitle: Text(date),
      trailing: Icon(
        icon,
        color: Colors.green,
      ),
    );
  }
}

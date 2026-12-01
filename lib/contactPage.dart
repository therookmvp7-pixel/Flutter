
import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    final contacts = [
      'Алексей',
      'Мария',
      'Данияр',
      'Айдана',
      'Flutter Teacher',
    ];

    return ListView.builder(
      itemCount: contacts.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: const Color(0xFF2AABEE),
            child: Text(
              contacts[index][0],
              style: const TextStyle(color: Colors.white),
            ),
          ),
          title: Text(contacts[index]),
          subtitle: const Text('в сети'),
        );
      },
    );
  }
}


import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Настройки'),
      ),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.person),
            title: Text('Мой профиль'),
            subtitle: Text('Изменить имя и номер телефона'),
          ),
          ListTile(
            leading: Icon(Icons.notifications),
            title: Text('Уведомления'),
            subtitle: Text('Звуки и оповещения'),
          ),
          ListTile(
            leading: Icon(Icons.lock),
            title: Text('Конфиденциальность'),
            subtitle: Text('Настройки безопасности'),
          ),
          ListTile(
            leading: Icon(Icons.language),
            title: Text('Язык'),
            subtitle: Text('Русский'),
          ),
          ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('О приложении'),
            subtitle: Text('Telegram'),
          ),
        ],
      ),
    );
  }
}

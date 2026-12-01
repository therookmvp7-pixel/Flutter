
import 'package:flutter/material.dart';
import 'settingPage.dart';

class DrawerPage extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;
  final Function(int) onSelectPage;

  const DrawerPage({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
    required this.onSelectPage,
  });

  @override
  Widget build(BuildContext context) {
    const telegramBlue = Color(0xFF2AABEE);

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            height: 170,
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: telegramBlue,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: const [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person,
                    size: 34,
                    color: telegramBlue,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'Канат Мамажанов',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '+996 700 123 456',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          drawerItem(
            context,
            icon: Icons.chat,
            title: 'Чаты',
            onTap: () {
              Navigator.pop(context);
              onSelectPage(0);
            },
          ),
          drawerItem(
            context,
            icon: Icons.call,
            title: 'Звонки',
            onTap: () {
              Navigator.pop(context);
              onSelectPage(1);
            },
          ),
          drawerItem(
            context,
            icon: Icons.person_2,
            title: 'Контакты',
            onTap: () {
              Navigator.pop(context);
              onSelectPage(2);
            },
          ),
          const Divider(),
          drawerItem(
            context,
            icon: Icons.settings,
            title: 'Настройки',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SettingsPage(),
                ),
              );
            },
          ),
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode),
            title: const Text('Тёмная тема'),
            value: themeMode == ThemeMode.dark,
            onChanged: (value) {
              onToggleTheme();
            },
          ),
        ],
      ),
    );
  }

  Widget drawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: onTap,
      horizontalTitleGap: 8,
    );
  }
}

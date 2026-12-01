
import 'package:flutter/material.dart';
import 'drawerPage.dart';
import 'chatPage.dart';
import 'callPage.dart';
import 'contactPage.dart';

class HomePage extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  const HomePage({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<String> _titles = [
    'Telegram',
    'Звонки',
    'Контакты',
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      const ChatsPage(),
      const CallPage(),
      const ContactPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
      ),
      drawer: DrawerPage(
        onToggleTheme: widget.onToggleTheme,
        themeMode: widget.themeMode,
        onSelectPage: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: 'Чаты',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.call),
            label: 'Звонки',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Контакты',
          ),
        ],
      ),
    );
  }
}

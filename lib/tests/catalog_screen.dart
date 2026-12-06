import 'package:flutter/material.dart';
import 'detail_screen.dart';

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  static const int _itemCount = 10;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Каталог'),
      ),
      body: ListView.builder(
        itemCount: _itemCount,
        itemBuilder: (context, index) {
          final number = index + 1;
          final title = 'Item $number';
          final description = 'Описание элемента $number';

          return ListTile(
            leading: const Icon(Icons.article_outlined),
            title: Text(title),
            subtitle: Text(description),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  
                  builder: (context) => DetailScreen(
                    title: title,
                    description: description,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
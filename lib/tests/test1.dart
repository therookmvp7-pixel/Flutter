import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.deepPurple),
      home: Scaffold(
        appBar: AppBar(title: const Text('Обратная связь'), centerTitle: true),
        body: const Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FeedbackHeader(), // Stateless часть
              SizedBox(height: 16),
              FeedbackForm(), // Stateful часть
            ],
          ),
        ),
      ),
    );
  }
}


class FeedbackHeader extends StatelessWidget {
  const FeedbackHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Напишите нам',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        Text('Введите ваше имя и нажмите кнопку отправки.'),
      ],
    );
  }
}


class FeedbackForm extends StatefulWidget {
  const FeedbackForm({super.key});

  @override
  State<FeedbackForm> createState() => _FeedbackFormState();
}

class _FeedbackFormState extends State<FeedbackForm> {
  String name = "";
  bool isSent = false;
  bool hasError = false;
  final TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void send() {
    
    if (name.trim().isEmpty) {
      setState(() {
        hasError = true;
        isSent = false;
      });
      return;
    }
    setState(() {
      hasError = false;
      isSent = true;
    });
    controller.clear(); 
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          decoration: InputDecoration(
            labelText: 'Ваше имя',
            border: const OutlineInputBorder(),
            errorText: hasError ? 'Имя не должно быть пустым' : null,
          ),
          onChanged: (value) {
            name = value;
          },
        ),
        const SizedBox(height: 16),
        Center(
          child: ElevatedButton(
            onPressed: send,
            child: const Text('Отправить'),
          ),
        ),
        const SizedBox(height: 16),
        if (isSent)
          Center(
            child: Text(
              'Отправлено! Спасибо, $name',
              style: const TextStyle(
                color: Colors.green, // Цвет текста после отправки
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
      ],
    );
  }
}
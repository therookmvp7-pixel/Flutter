import 'package:flutter/material.dart';
import 'calculatorScreen.dart';

class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Мини-калькулятор',
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFFF3F4FC),
      ),
      home: CalculatorScreen(),
    );
  }
}
import 'package:flutter/material.dart';

class TemperatureApp extends StatefulWidget {
  @override
  State<TemperatureApp> createState() => TemperatureAppState();
}

class TemperatureAppState extends State<TemperatureApp> {
  int temp = 0;
  @override
  Widget build(BuildContext context) { 
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Счетчик температуры'),
          centerTitle: true,
          backgroundColor: Colors.blue,
          
        ),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Темппература', style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ) ,)
            ],
          ),
        ),
      ),
    );
}
}
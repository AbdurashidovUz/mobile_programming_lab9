import 'package:flutter/material.dart';

void main() {
  runApp(Task2App());
}

class Task2App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Task 2: Custom Stateless Widget')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomTitle(text: 'Hello Flutter', color: Colors.purple),
              CustomTitle(text: 'Custom Widget', color: Colors.teal),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomTitle extends StatelessWidget {
  final String text;
  final Color color;

  const CustomTitle({required this.text, required this.color, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color),
    );
  }
}

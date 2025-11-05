import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(Task5App());

class Task5App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Task 5: AnimatedContainer')),
        body: Center(child: AnimatedBox()),
      ),
    );
  }
}

class AnimatedBox extends StatefulWidget {
  @override
  _AnimatedBoxState createState() => _AnimatedBoxState();
}

class _AnimatedBoxState extends State<AnimatedBox> {
  double width = 100;
  double height = 100;
  Color color = Colors.blue;
  double borderRadius = 8;

  void change() {
    final random = Random();
    setState(() {
      width = random.nextDouble() * 200 + 50;
      height = random.nextDouble() * 200 + 50;
      color = Color.fromRGBO(random.nextInt(256), random.nextInt(256), random.nextInt(256), 1);
      borderRadius = random.nextDouble() * 50;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: change,
      child: AnimatedContainer(
        width: width,
        height: height,
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(borderRadius)),
        duration: Duration(seconds: 1),
        curve: Curves.easeInOut,
      ),
    );
  }
}

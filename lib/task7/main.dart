import 'package:flutter/material.dart';

void main() => runApp(Task7App());

class Task7App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Task 7: GestureDetector')),
        body: GestureBox(),
      ),
    );
  }
}

class GestureBox extends StatefulWidget {
  @override
  _GestureBoxState createState() => _GestureBoxState();
}

class _GestureBoxState extends State<GestureBox> {
  Color color = Colors.grey;

  void changeColor(String gesture) {
    setState(() {
      switch (gesture) {
        case 'tap':
          color = Colors.green;
          break;
        case 'doubleTap':
          color = Colors.blue;
          break;
        case 'longPress':
          color = Colors.red;
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: () => changeColor('tap'),
        onDoubleTap: () => changeColor('doubleTap'),
        onLongPress: () => changeColor('longPress'),
        child: Container(
          width: 200,
          height: 200,
          color: color,
          child: Center(child: Text('Tap/DoubleTap/LongPress', textAlign: TextAlign.center)),
        ),
      ),
    );
  }
}

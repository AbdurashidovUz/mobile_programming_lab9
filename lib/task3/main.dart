import 'package:flutter/material.dart';

void main() {
  runApp(Task3App());
}

class Task3App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Task 3: Custom Counter')),
        body: Center(child: CustomCounter()),
      ),
    );
  }
}

class CustomCounter extends StatefulWidget {
  const CustomCounter({Key? key}) : super(key: key);

  @override
  _CustomCounterState createState() => _CustomCounterState();
}

class _CustomCounterState extends State<CustomCounter> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          onPressed: () => setState(() => count--),
          child: Text('-'),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text('$count', style: TextStyle(fontSize: 24)),
        ),
        ElevatedButton(
          onPressed: () => setState(() => count++),
          child: Text('+'),
        ),
      ],
    );
  }
}

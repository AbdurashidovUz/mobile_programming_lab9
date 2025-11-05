import 'package:flutter/material.dart';

void main() {
  runApp(Task4App());
}

class Task4App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Task 4: Combining Widgets')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomTitle(text: 'Welcome', color: Colors.blue),
              SizedBox(height: 20),
              CustomCounter(),
            ],
          ),
        ),
      ),
    );
  }
}

// Reusable CustomTitle
class CustomTitle extends StatelessWidget {
  final String text;
  final Color color;
  const CustomTitle({required this.text, required this.color, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color));
  }
}

// Reusable CustomCounter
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
        ElevatedButton(onPressed: () => setState(() => count--), child: Text('-')),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text('$count', style: TextStyle(fontSize: 24)),
        ),
        ElevatedButton(onPressed: () => setState(() => count++), child: Text('+')),
      ],
    );
  }
}

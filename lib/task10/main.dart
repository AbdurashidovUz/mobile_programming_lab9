import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(Task10App());

class Task10App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MiniHome());
  }
}

class MiniHome extends StatefulWidget {
  @override
  _MiniHomeState createState() => _MiniHomeState();
}

class _MiniHomeState extends State<MiniHome> {
  bool isDark = false;
  int counter = 0;
  Color boxColor = Colors.blue;
  double size = 100;
  double borderRadius = 8;

  void changeBox() {
    final random = Random();
    setState(() {
      size = random.nextDouble() * 150 + 50;
      boxColor = Color.fromRGBO(random.nextInt(256), random.nextInt(256), random.nextInt(256), 1);
      borderRadius = random.nextDouble() * 50;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: isDark ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(title: Text('Task 10: Mini Project')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomTitle(text: 'Counter & Box', color: Colors.orange),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(onPressed: () => setState(() => counter--), child: Text('-')),
                  Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text('$counter', style: TextStyle(fontSize: 24))),
                  ElevatedButton(onPressed: () => setState(() => counter++), child: Text('+')),
                ],
              ),
              SizedBox(height: 20),
              GestureDetector(
                onTap: changeBox,
                child: AnimatedContainer(
                  duration: Duration(seconds: 1),
                  width: size,
                  height: size,
                  decoration: BoxDecoration(color: boxColor, borderRadius: BorderRadius.circular(borderRadius)),
                ),
              ),
              SizedBox(height: 20),
              Switch(
                  value: isDark,
                  onChanged: (val) => setState(() => isDark = val),
                  activeColor: Colors.black)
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
  const CustomTitle({required this.text, required this.color, Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Text(text, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color));
  }
}

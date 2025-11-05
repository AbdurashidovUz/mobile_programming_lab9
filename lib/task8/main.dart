import 'package:flutter/material.dart';

void main() => runApp(Task8App());

class Task8App extends StatefulWidget {
  @override
  _Task8AppState createState() => _Task8AppState();
}

class _Task8AppState extends State<Task8App> {
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: isDark ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(title: Text('Task 8: Themed App')),
        body: Center(
          child: SwitchListTile(
            title: Text('Dark Mode'),
            value: isDark,
            onChanged: (val) => setState(() => isDark = val),
          ),
        ),
      ),
    );
  }
}

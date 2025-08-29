import 'dart:math';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Color _backgroundColor = Colors.white;

  void _changeColor() {
    setState(() {
      _backgroundColor = Color.fromARGB(
        255,
        Random().nextInt(256),
        Random().nextInt(256),
        Random().nextInt(256),
      );
    });
  }

  bool _isDark(Color color) {
    double brightness =
        (color.red * 0.299 + color.green * 0.587 + color.blue * 0.114) / 255;
    return brightness < 0.5;
  }

  @override
  Widget build(BuildContext context) {
    bool darkBg = _isDark(_backgroundColor);

    return Scaffold(
      backgroundColor: _backgroundColor,
      body: Center(
        child: ElevatedButton(
          onPressed: _changeColor,
          style: ElevatedButton.styleFrom(
            backgroundColor: darkBg ? Colors.white : Colors.black,
            foregroundColor: darkBg ? Colors.black : Colors.white,
            padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
            textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          child: const Text("Change Color!"),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: DoubleTap());
  }
}

class DoubleTap extends StatefulWidget {
  const DoubleTap({super.key});

  @override
  State<DoubleTap> createState() => _DoubleTapState();
}

class _DoubleTapState extends State<DoubleTap> {
  Color boxColor = Colors.blue;

  void changeColor() {
    setState(() {
      boxColor = boxColor == Colors.blue ? Colors.red : Colors.blue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('6451071055')),
      body: Center(
        child: GestureDetector(
          onDoubleTap: () {
            changeColor();
          },
          child: Container(width: 200, height: 200, color: boxColor),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: TapDemo());
  }
}

class TapDemo extends StatelessWidget {
  const TapDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tap Demo (6451071055)')),
      body: Center(
        child: GestureDetector(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('You Tapped the box!')),
            );
          },
          child: Container(
            width: 200,
            height: 200,
            color: Colors.purpleAccent,
            alignment: Alignment.center,
            child: const Text(
              'Tap me',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ),
      ),
    );
  }
}

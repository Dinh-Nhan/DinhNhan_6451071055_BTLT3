import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: LongPress());
  }
}

class LongPress extends StatelessWidget {
  const LongPress({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('6451071055')),
      body: Center(
        child: GestureDetector(
          onLongPress: () {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Long press detected')));
          },
          child: Card(child: const Text('Press and hold me')),
        ),
      ),
    );
  }
}

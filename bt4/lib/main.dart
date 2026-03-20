import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: TapCount());
  }
}

class TapCount extends StatefulWidget {
  const TapCount({super.key});

  @override
  State<TapCount> createState() => _TapCountState();
}

class _TapCountState extends State<TapCount> {
  int count = 0;

  void tapCount() {
    setState(() {
      count++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('6451071055')),
      body: Center(
        child: Column(
          children: [
            Text('Tap count: $count'),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: tapCount, child: const Text('Tap Here')),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: PointerDemo());
  }
}

class PointerDemo extends StatefulWidget {
  const PointerDemo({super.key});

  @override
  State<PointerDemo> createState() => _PointerDemoState();
}

class _PointerDemoState extends State<PointerDemo> {
  double x = 0;
  double y = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pointer Event')),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Text('X: $x, Y: $y'),
          const SizedBox(height: 20),
          Expanded(
            child: Listener(
              onPointerDown: (event) {
                setState(() {
                  x = event.position.dx;
                  y = event.position.dy;
                });
              },
              child: Container(width: double.infinity, color: Colors.blue[200]),
            ),
          ),
        ],
      ),
    );
  }
}

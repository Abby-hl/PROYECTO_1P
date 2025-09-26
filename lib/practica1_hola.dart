import 'package:flutter/material.dart';
import 'dart:async';
import 'drawer.dart';

class Practica1 extends StatefulWidget {
  const Practica1({super.key});

  @override
  State<Practica1> createState() => _Practica1State();
}

class _Practica1State extends State<Practica1> {
  final colores = [
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.orange,
    Colors.purple,
    Colors.teal,
    Colors.pink,
    Colors.amber,
    Colors.indigo,
    Colors.cyan,
  ];

  int colorIndex = 0;
  late Timer timer;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        colorIndex = (colorIndex + 1) % colores.length;
      });
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Práctica 1 - Hola Mundo")),
      drawer: MyDrawer(),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.blueAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 500),
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: colores[colorIndex],
              shadows: const [
                Shadow(
                  blurRadius: 8,
                  color: Colors.black45,
                  offset: Offset(2, 2),
                ),
              ],
            ),
            child: const Text("Hola Mundo"),
          ),
        ),
      ),
    );
  }
}

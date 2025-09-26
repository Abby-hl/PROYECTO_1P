import 'package:flutter/material.dart';
import 'drawer.dart';

class Practica3 extends StatefulWidget {
  const Practica3({super.key});

  @override
  State<Practica3> createState() => _Practica3State();
}

class _Practica3State extends State<Practica3> {
  int _contador = 0;
  final colores = [
    Colors.redAccent,
    Colors.greenAccent,
    Colors.blueAccent,
    Colors.orangeAccent,
    Colors.purpleAccent,
    Colors.tealAccent,
    Colors.pinkAccent,
    Colors.amberAccent,
    Colors.indigoAccent,
    Colors.cyanAccent,
  ];

  void _incrementar() {
    setState(() {
      _contador++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Práctica 3 - Hola Mundo Incremental"),
        backgroundColor: Colors.deepPurple,
      ),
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
          child: ListView(
            shrinkWrap: true,
            children: List.generate(_contador, (i) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: AnimatedOpacity(
                    opacity: 1,
                    duration: Duration(milliseconds: 400 + (i * 150)),
                    child: Text(
                      "Hola Mundo",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: colores[i % colores.length],
                        shadows: [
                          Shadow(
                            blurRadius: 8,
                            color: colores[i % colores.length].withOpacity(0.7),
                            offset: const Offset(2, 2),
                          ),
                          const Shadow(
                            blurRadius: 12,
                            color: Colors.black45,
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orangeAccent,
        onPressed: _incrementar,
        child: const Icon(Icons.add, size: 30, color: Colors.white),
      ),
    );
  }
}

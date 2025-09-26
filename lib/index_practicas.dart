import 'package:flutter/material.dart';
import 'package:proyecto_1p/drawer.dart';

class IndexPracticas extends StatelessWidget {
  final List<Map<String, dynamic>> practicas = [
    {
      'title': 'P1 - Hola Mundo',
      'route': '/practica1',
      'color': Colors.tealAccent,
      'icon': Icons.code,
    },
    {
      'title': 'P2 - Botón 10 veces',
      'route': '/practica2',
      'color': Colors.greenAccent,
      'icon': Icons.touch_app,
    },
    {
      'title': 'P3 - Incremental',
      'route': '/practica3',
      'color': Colors.limeAccent,
      'icon': Icons.add,
    },
    {
      'title': 'P4 - Formulario',
      'route': '/practica4',
      'color': Colors.cyanAccent,
      'icon': Icons.format_align_center,
    },
    {
      'title': 'P5 - Juego RPS',
      'route': '/rps',
      'color': Colors.yellowAccent,
      'icon': Icons.sports_handball,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Índice de Prácticas',
          style: TextStyle(
            color: Colors.cyanAccent,
            fontWeight: FontWeight.bold,
            fontSize: 22,
            shadows: [
              Shadow(
                blurRadius: 6,
                color: Colors.blueAccent,
                offset: Offset(0, 0),
              ),
            ],
          ),
        ),
        backgroundColor: Colors.black,
        centerTitle: true,
      ),
      drawer: const MyDrawer(),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black, Color(0xFF0A0033)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.all(12),
        child: ListView.builder(
          itemCount: practicas.length,
          itemBuilder: (context, index) {
            final item = practicas[index];
            return GestureDetector(
              onTap: () => Navigator.pushNamed(context, item['route']),
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  gradient: LinearGradient(
                    colors: [
                      item['color'].withOpacity(0.2),
                      item['color'].withOpacity(0.5),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: Border.all(color: item['color'], width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: item['color'].withOpacity(0.8),
                      blurRadius: 15,
                      spreadRadius: 2,
                      offset: const Offset(0, 0),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          item['icon'],
                          size: 36,
                          color: item['color'],
                          shadows: [
                            Shadow(
                              blurRadius: 20,
                              color: item['color'].withOpacity(0.8),
                              offset: const Offset(0, 0),
                            ),
                          ],
                        ),
                        const SizedBox(width: 12),
                        Text(
                          item['title'],
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            shadows: [
                              Shadow(
                                blurRadius: 10,
                                color: item['color'].withOpacity(0.7),
                                offset: const Offset(0, 0),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Icon(Icons.arrow_forward_ios, color: Colors.white),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

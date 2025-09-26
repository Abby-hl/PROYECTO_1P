import 'package:flutter/material.dart';
import 'dart:math';
import 'drawer.dart';

class RpsGame extends StatefulWidget {
  const RpsGame({super.key});

  @override
  State<RpsGame> createState() => _RpsGameState();
}

class _RpsGameState extends State<RpsGame> {
  final List<String> opciones = ['Piedra', 'Papel', 'Tijera'];

  String resultado = '';
  String eleccionUsuario = '';
  String eleccionPC = '';
  int puntosUsuario = 0;
  int puntosPC = 0;

  void jugar(String eleccion) {
    final pc = opciones[Random().nextInt(3)];
    String res = '';

    if (eleccion == pc)
      res = 'Empate';
    else if ((eleccion == 'Piedra' && pc == 'Tijera') ||
        (eleccion == 'Papel' && pc == 'Piedra') ||
        (eleccion == 'Tijera' && pc == 'Papel')) {
      res = '¡Ganaste!';
      puntosUsuario++;
    } else {
      res = 'Perdiste';
      puntosPC++;
    }

    setState(() {
      eleccionUsuario = eleccion;
      eleccionPC = pc;
      resultado = res;
    });
  }

  void reiniciar() {
    setState(() {
      puntosUsuario = 0;
      puntosPC = 0;
      resultado = '';
      eleccionUsuario = '';
      eleccionPC = '';
    });
  }

  Widget _iconoOpcion(String opcion, double size, Color color) {
    switch (opcion) {
      case 'Piedra':
        return Icon(Icons.circle, size: size, color: color);
      case 'Papel':
        return Icon(Icons.description, size: size, color: color);
      case 'Tijera':
        return Icon(Icons.content_cut, size: size, color: color);
      default:
        return const SizedBox();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colores = [Colors.redAccent, Colors.greenAccent, Colors.blueAccent];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Juego: Piedra, Papel o Tijera'),
        backgroundColor: Colors.deepPurple,
      ),
      drawer: MyDrawer(),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.blueAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 10),
            const Text(
              'Elige tu opción',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: [
                  Shadow(
                    blurRadius: 6,
                    color: Colors.black45,
                    offset: Offset(2, 2),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: opciones.map((opcion) {
                final index = opciones.indexOf(opcion);
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colores[index],
                    padding: const EdgeInsets.all(20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    elevation: 8,
                    shadowColor: colores[index].withOpacity(0.5),
                  ),
                  onPressed: () => jugar(opcion),
                  child: _iconoOpcion(opcion, 60, Colors.white),
                );
              }).toList(),
            ),
            const SizedBox(height: 30),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              child: resultado.isNotEmpty
                  ? Column(
                      key: ValueKey(resultado),
                      children: [
                        Text(
                          'Resultado: $resultado',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: resultado == '¡Ganaste!'
                                ? Colors.greenAccent
                                : resultado == 'Perdiste'
                                ? Colors.redAccent
                                : Colors.yellowAccent,
                            shadows: const [
                              Shadow(
                                blurRadius: 6,
                                color: Colors.black45,
                                offset: Offset(2, 2),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _iconoOpcion(eleccionUsuario, 50, Colors.white),
                            const SizedBox(width: 20),
                            const Text(
                              'VS',
                              style: TextStyle(
                                fontSize: 28,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 20),
                            _iconoOpcion(eleccionPC, 50, Colors.white),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Marcador: Usuario $puntosUsuario - PC $puntosPC',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    )
                  : const SizedBox(),
            ),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                padding: const EdgeInsets.symmetric(
                  horizontal: 50,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                elevation: 8,
                shadowColor: Colors.pinkAccent.withOpacity(0.6),
              ),
              onPressed: reiniciar,
              child: const Text(
                'Reiniciar marcador',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      blurRadius: 4,
                      color: Colors.black38,
                      offset: Offset(2, 2),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

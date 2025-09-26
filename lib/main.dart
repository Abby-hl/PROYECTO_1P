import 'package:flutter/material.dart';
import 'drawer.dart';
import 'index_practicas.dart';
import 'kit_offline.dart';
import 'practica1_hola.dart';
import 'practica2_boton.dart';
import 'practica3_incremental.dart';
import 'practica4_formulario.dart';
import 'rps_game.dart';
import 'settings.dart';

void main() {
  runApp(const AppHubPortafolio());
}

class AppHubPortafolio extends StatefulWidget {
  const AppHubPortafolio({super.key});

  @override
  _AppHubPortafolioState createState() => _AppHubPortafolioState();
}

class _AppHubPortafolioState extends State<AppHubPortafolio> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AppHub Portafolio',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: _themeMode,
      routes: {
        '/': (context) => const HubScreen(),
        '/practicas': (context) => IndexPracticas(),
        '/kit': (context) => KitOffline(),
        '/settings': (context) => SettingsScreen(toggleTheme: _toggleTheme),
        '/practica1': (context) => const Practica1(),
        '/practica2': (context) => const Practica2(),
        '/practica3': (context) => const Practica3(),
        '/practica4': (context) => const Practica4(),
        '/rps': (context) => const RpsGame(),
        '/about': (context) => AboutScreen(),
      },
    );
  }
}

class HubScreen extends StatelessWidget {
  const HubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'AppHub Portafolio',
          style: TextStyle(
            color: Colors.cyanAccent,
            fontSize: 26,
            fontWeight: FontWeight.bold,
            fontFamily: 'RobotoMono',
            shadows: [
              Shadow(
                blurRadius: 8,
                color: Colors.blueAccent,
                offset: Offset(0, 0),
              ),
            ],
          ),
        ),
        backgroundColor: Colors.transparent,
        centerTitle: true,
        elevation: 0,
      ),
      extendBodyBehindAppBar: true,
      drawer: const MyDrawer(),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black, Color(0xFF0A0033)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 2, // Mantiene botones rectangulares
          children: [
            _buildNeonButton(
              context,
              label: 'Prácticas',
              color: Colors.cyanAccent,
              iconColor: Colors.cyanAccent,
              route: '/practicas',
            ),
            _buildNeonButton(
              context,
              label: 'Kit Offline',
              color: Colors.purpleAccent,
              iconColor: Colors.pinkAccent,
              route: '/kit',
            ),
            _buildNeonButton(
              context,
              label: 'Ajustes',
              color: Colors.blueAccent,
              iconColor: Colors.orangeAccent,
              route: '/settings',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNeonButton(
    BuildContext context, {
    required String label,
    required Color color,
    required String route,
    required Color iconColor, // Nuevo parámetro para color del icono
    double fontSize = 18,
  }) {
    // Icono según el botón
    IconData icon;
    switch (label) {
      case 'Prácticas':
        icon = Icons.school;
        break;
      case 'Kit Offline':
        icon = Icons.build_circle;
        break;
      case 'Ajustes':
        icon = Icons.settings;
        break;
      default:
        icon = Icons.star;
    }

    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, route),
      child: AnimatedContainer(
        duration: const Duration(seconds: 2),
        curve: Curves.easeInOut,
        width: 180,
        height: 90,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [color.withOpacity(0.15), color.withOpacity(0.4)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.8),
              blurRadius: 20,
              spreadRadius: 3,
              offset: const Offset(0, 0),
            ),
          ],
          border: Border.all(color: color, width: 2.5),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 50, // Más grande
                color: iconColor, // Color llamativo por botón
                shadows: [
                  Shadow(
                    blurRadius: 30, // Glow intenso
                    color: iconColor.withOpacity(0.9),
                    offset: const Offset(0, 0),
                  ),
                  Shadow(
                    blurRadius: 15,
                    color: color.withOpacity(0.7),
                    offset: const Offset(0, 0),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: fontSize,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                  shadows: [
                    Shadow(
                      blurRadius: 12,
                      color: color,
                      offset: const Offset(0, 0),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

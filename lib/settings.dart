import 'package:flutter/material.dart';
import 'package:proyecto_1p/drawer.dart';

class SettingsScreen extends StatelessWidget {
  final Function toggleTheme;
  SettingsScreen({required this.toggleTheme});

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(title: Text('Ajustes')),
      drawer: MyDrawer(),
      body: ListView(
        children: [
          SwitchListTile(
            title: Text('Tema oscuro'),
            value: isDark,
            onChanged: (val) {
              toggleTheme(val);
            },
          ),
          ListTile(
            leading: Icon(Icons.info),
            title: Text('Acerca de'),
            onTap: () {
              Navigator.pushNamed(context, '/about');
            },
          ),
        ],
      ),
    );
  }
}

class AboutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Acerca de')),
      drawer: MyDrawer(),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Text(
            'AppHub Portafolio\nVersión: 1.0\nAutor: Tu Nombre\n\nIntegración de prácticas y Kit Offline con UI llamativa.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}

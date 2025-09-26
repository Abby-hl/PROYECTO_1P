import 'package:flutter/material.dart';
import 'dart:math';

class KitOffline extends StatefulWidget {
  @override
  _KitOfflineState createState() => _KitOfflineState();
}

class _KitOfflineState extends State<KitOffline> {
  // --- Módulo Notas ---
  List<String> notas = [];
  TextEditingController notaController = TextEditingController();

  // --- Módulo IMC ---
  TextEditingController pesoController = TextEditingController();
  TextEditingController estaturaController = TextEditingController();

  // --- Módulo Par/Impar ---
  int usuarioMarcador = 0;
  int cpuMarcador = 0;
  int usuarioEleccion = 0;
  String parImpar = "Par"; // default
  Random random = Random();

  @override
  void dispose() {
    notaController.dispose();
    pesoController.dispose();
    estaturaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Kit Offline',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.cyanAccent,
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
          bottom: TabBar(
            indicatorColor: Colors.purpleAccent,
            tabs: const [
              Tab(icon: Icon(Icons.note), text: 'Notas'),
              Tab(icon: Icon(Icons.monitor_weight), text: 'IMC'),
              Tab(icon: Icon(Icons.photo), text: 'Galería'),
              Tab(icon: Icon(Icons.casino), text: 'Par/Impar'),
            ],
          ),
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.black, Color(0xFF0A0033)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: TabBarView(
            children: [
              // -------------------- MODULO NOTAS --------------------
              Container(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    // Campo de texto
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.purpleAccent,
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.purpleAccent.withOpacity(0.7),
                            blurRadius: 12,
                            offset: const Offset(0, 0),
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: notaController,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: 'Nueva nota',
                          hintStyle: TextStyle(color: Colors.purpleAccent),
                          prefixIcon: const Icon(
                            Icons.note_add,
                            color: Colors.purpleAccent,
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Botones
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              if (notaController.text.trim().isNotEmpty) {
                                setState(() {
                                  notas.add(notaController.text.trim());
                                  notaController.clear();
                                });
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              decoration: BoxDecoration(
                                color: Colors.purpleAccent,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.purpleAccent.withOpacity(0.8),
                                    blurRadius: 15,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              child: const Center(
                                child: Text(
                                  'Agregar',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    shadows: [
                                      Shadow(
                                        blurRadius: 10,
                                        color: Colors.pinkAccent,
                                        offset: Offset(0, 0),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                notas.clear();
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.orangeAccent,
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.orangeAccent.withOpacity(0.6),
                                    blurRadius: 10,
                                    spreadRadius: 1,
                                  ),
                                ],
                              ),
                              child: const Center(
                                child: Text(
                                  'Borrar todo',
                                  style: TextStyle(
                                    color: Colors.orangeAccent,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Lista de notas
                    Expanded(
                      child: ListView.builder(
                        itemCount: notas.length,
                        itemBuilder: (context, index) {
                          return Container(
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.purple.shade900,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Colors.purpleAccent,
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.purpleAccent.withOpacity(0.6),
                                  blurRadius: 6,
                                  offset: const Offset(0, 0),
                                ),
                              ],
                            ),
                            child: Text(
                              notas[index],
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),

              // -------------------- MODULO IMC --------------------
              Container(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    _buildNeonTextField(
                      estaturaController,
                      'Estatura (m)',
                      Icons.height,
                    ),
                    const SizedBox(height: 12),
                    _buildNeonTextField(
                      pesoController,
                      'Peso (kg)',
                      Icons.monitor_weight,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              double? peso = double.tryParse(
                                pesoController.text,
                              );
                              double? estatura = double.tryParse(
                                estaturaController.text,
                              );
                              if (peso == null ||
                                  estatura == null ||
                                  peso <= 0 ||
                                  estatura <= 0)
                                return;
                              double imc = peso / (estatura * estatura);
                              String categoria;
                              if (imc < 18.5)
                                categoria = "Bajo peso";
                              else if (imc < 25)
                                categoria = "Normal";
                              else if (imc < 30)
                                categoria = "Sobrepeso";
                              else
                                categoria = "Obesidad";
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'IMC: ${imc.toStringAsFixed(1)} ($categoria)',
                                  ),
                                  backgroundColor: Colors.purpleAccent,
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              decoration: BoxDecoration(
                                color: Colors.purpleAccent,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.purpleAccent.withOpacity(0.8),
                                    blurRadius: 15,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              child: const Center(
                                child: Text(
                                  'Calcular',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              pesoController.clear();
                              estaturaController.clear();
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.purpleAccent,
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.purpleAccent.withOpacity(0.6),
                                    blurRadius: 10,
                                    offset: const Offset(0, 0),
                                  ),
                                ],
                              ),
                              child: const Center(
                                child: Text(
                                  'Limpiar',
                                  style: TextStyle(
                                    color: Colors.purpleAccent,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // -------------------- MODULO GALERIA --------------------
              Container(
                padding: const EdgeInsets.all(12),
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  children: [
                    for (int i = 1; i <= 4; i++)
                      GestureDetector(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: Text('Imagen $i'),
                              content: Image.asset('assets/images/img$i.jpg'),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('Cerrar'),
                                ),
                              ],
                            ),
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color: Colors.purpleAccent,
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.purpleAccent.withOpacity(0.6),
                                blurRadius: 10,
                                offset: const Offset(0, 0),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Image.asset(
                              'assets/images/img$i.jpg',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              // -------------------- MODULO PAR/IMPAR --------------------
              Container(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Text(
                      'Marcador: Usuario $usuarioMarcador - CPU $cpuMarcador',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.cyanAccent,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ChoiceChip(
                          label: const Text('Par'),
                          selected: parImpar == 'Par',
                          selectedColor: Colors.purpleAccent,
                          onSelected: (_) => setState(() => parImpar = 'Par'),
                        ),
                        const SizedBox(width: 12),
                        ChoiceChip(
                          label: const Text('Impar'),
                          selected: parImpar == 'Impar',
                          selectedColor: Colors.purpleAccent,
                          onSelected: (_) => setState(() => parImpar = 'Impar'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      children: List.generate(6, (index) {
                        return ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                          ),
                          onPressed: () {
                            int cpuNum = random.nextInt(6);
                            int suma = index + cpuNum;
                            bool usuarioGana =
                                (suma % 2 == 0 && parImpar == 'Par') ||
                                (suma % 2 != 0 && parImpar == 'Impar');
                            setState(() {
                              if (usuarioGana)
                                usuarioMarcador++;
                              else
                                cpuMarcador++;
                              usuarioEleccion = index;
                            });
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Elegiste $index, CPU $cpuNum → Suma: $suma → ${usuarioGana ? "Ganaste 🎉" : "Perdiste 😢"}',
                                ),
                                backgroundColor: Colors.deepPurple,
                              ),
                            );
                          },
                          child: Text('$index'),
                        );
                      }),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                          color: Colors.deepPurple,
                          width: 2,
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          usuarioMarcador = 0;
                          cpuMarcador = 0;
                        });
                      },
                      child: const Text(
                        'Reiniciar marcador',
                        style: TextStyle(color: Colors.deepPurple),
                      ),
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

  Widget _buildNeonTextField(
    TextEditingController controller,
    String hint,
    IconData icon,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.purpleAccent, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.purpleAccent.withOpacity(0.7),
            blurRadius: 12,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: Colors.purpleAccent),
          prefixIcon: Icon(icon, color: Colors.purpleAccent),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 14,
            horizontal: 12,
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'drawer.dart';

class Practica4 extends StatefulWidget {
  const Practica4({super.key});

  @override
  State<Practica4> createState() => _Practica4State();
}

class _Practica4State extends State<Practica4> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nombreCtrl = TextEditingController();
  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _passCtrl = TextEditingController();
  final TextEditingController _confirmCtrl = TextEditingController();

  final FocusNode _focusNombre = FocusNode();
  final FocusNode _focusEmail = FocusNode();
  final FocusNode _focusPass = FocusNode();
  final FocusNode _focusConfirm = FocusNode();

  bool _ocultarPass = true;
  bool _ocultarConfirm = true;
  bool _aceptaTerminos = false;
  bool _submitted = false;
  final RegExp _emailReg = RegExp(r'^[\w\-.]+@([\w-]+\.)+[\w-]{2,}$');

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    _focusNombre.dispose();
    _focusEmail.dispose();
    _focusPass.dispose();
    _focusConfirm.dispose();
    super.dispose();
  }

  String? _validarNombre(String? v) {
    if (v == null || v.trim().isEmpty) return 'Nombre obligatorio';
    if (v.trim().length < 3) return 'Mínimo 3 caracteres';
    return null;
  }

  String? _validarEmail(String? v) {
    if (v == null || v.trim().isEmpty) return 'Email obligatorio';
    if (!_emailReg.hasMatch(v.trim())) return 'Email inválido';
    return null;
  }

  String? _validarPassword(String? v) {
    if (v == null || v.isEmpty) return 'Contraseña obligatoria';
    if (v.length < 6) return 'Mínimo 6 caracteres';
    return null;
  }

  String? _validarConfirm(String? v) {
    if (v == null || v.isEmpty) return 'Confirma la contraseña';
    if (v != _passCtrl.text) return 'Las contraseñas no coinciden';
    return null;
  }

  void _enviar() {
    setState(() => _submitted = true);
    final isValidForm = _formKey.currentState?.validate() ?? false;
    if (!_aceptaTerminos) {}
    if (isValidForm && _aceptaTerminos) {
      final nombre = _nombreCtrl.text.trim();
      final email = _emailCtrl.text.trim();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Registrado: $nombre ($email)'),
          backgroundColor: Colors.purpleAccent,
        ),
      );
    } else {
      if (_validarNombre(_nombreCtrl.text) != null)
        FocusScope.of(context).requestFocus(_focusNombre);
      else if (_validarEmail(_emailCtrl.text) != null)
        FocusScope.of(context).requestFocus(_focusEmail);
      else if (_validarPassword(_passCtrl.text) != null)
        FocusScope.of(context).requestFocus(_focusPass);
      else if (_validarConfirm(_confirmCtrl.text) != null)
        FocusScope.of(context).requestFocus(_focusConfirm);
    }
  }

  void _limpiar() {
    _formKey.currentState?.reset();
    _nombreCtrl.clear();
    _emailCtrl.clear();
    _passCtrl.clear();
    _confirmCtrl.clear();
    setState(() {
      _ocultarPass = true;
      _ocultarConfirm = true;
      _aceptaTerminos = false;
      _submitted = false;
    });
    FocusScope.of(context).requestFocus(_focusNombre);
  }

  Widget _neonTextField(
    TextEditingController controller,
    FocusNode focus,
    String label,
    IconData icon, {
    bool obscure = false,
    Widget? suffix,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.purpleAccent, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.purpleAccent.withOpacity(0.7),
            blurRadius: 12,
            spreadRadius: 1,
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        focusNode: focus,
        obscureText: obscure,
        style: const TextStyle(color: Colors.white),
        validator: (v) {
          if (label == 'Nombre') return _validarNombre(v);
          if (label == 'Email') return _validarEmail(v);
          if (label == 'Contraseña') return _validarPassword(v);
          if (label == 'Confirmar contraseña') return _validarConfirm(v);
          return null;
        },
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.purpleAccent),
          prefixIcon: Icon(icon, color: Colors.purpleAccent),
          suffixIcon: suffix,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 14,
            horizontal: 12,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Práctica 4 - Registro',
          style: TextStyle(
            color: Colors.cyanAccent,
            shadows: [
              Shadow(
                blurRadius: 6,
                color: Colors.blueAccent,
                offset: Offset(1, 1),
              ),
            ],
          ),
        ),
        backgroundColor: Colors.black,
      ),
      drawer: MyDrawer(),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black, Color(0xFF0A0033)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            autovalidateMode: _submitted
                ? AutovalidateMode.always
                : AutovalidateMode.disabled,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 10),
                const Text(
                  'Registro',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.cyanAccent,
                    shadows: [
                      Shadow(
                        blurRadius: 12,
                        color: Colors.blueAccent,
                        offset: Offset(0, 0),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 18),
                _neonTextField(
                  _nombreCtrl,
                  _focusNombre,
                  'Nombre',
                  Icons.person,
                ),
                const SizedBox(height: 12),
                _neonTextField(_emailCtrl, _focusEmail, 'Email', Icons.email),
                const SizedBox(height: 12),
                _neonTextField(
                  _passCtrl,
                  _focusPass,
                  'Contraseña',
                  Icons.lock,
                  obscure: _ocultarPass,
                  suffix: IconButton(
                    icon: Icon(
                      _ocultarPass ? Icons.visibility : Icons.visibility_off,
                      color: Colors.purpleAccent,
                    ),
                    onPressed: () =>
                        setState(() => _ocultarPass = !_ocultarPass),
                  ),
                ),
                const SizedBox(height: 12),
                _neonTextField(
                  _confirmCtrl,
                  _focusConfirm,
                  'Confirmar contraseña',
                  Icons.lock_outline,
                  obscure: _ocultarConfirm,
                  suffix: IconButton(
                    icon: Icon(
                      _ocultarConfirm ? Icons.visibility : Icons.visibility_off,
                      color: Colors.purpleAccent,
                    ),
                    onPressed: () =>
                        setState(() => _ocultarConfirm = !_ocultarConfirm),
                  ),
                ),
                const SizedBox(height: 12),
                FormField<bool>(
                  initialValue: _aceptaTerminos,
                  validator: (v) =>
                      v == true ? null : 'Debes aceptar los términos',
                  builder: (state) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            value: _aceptaTerminos,
                            onChanged: (val) {
                              setState(() {
                                _aceptaTerminos = val ?? false;
                                state.didChange(val);
                              });
                            },
                            fillColor: MaterialStateProperty.all(
                              Colors.purpleAccent,
                            ),
                          ),
                          const Expanded(
                            child: Text(
                              'Acepto términos y condiciones',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                      if (state.hasError)
                        Padding(
                          padding: const EdgeInsets.only(left: 12),
                          child: Text(
                            state.errorText ?? '',
                            style: const TextStyle(
                              color: Colors.redAccent,
                              fontSize: 12,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purpleAccent,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: _enviar,
                        child: const Text(
                          'Enviar',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            shadows: [
                              Shadow(color: Colors.pinkAccent, blurRadius: 8),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.purpleAccent),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: _limpiar,
                        child: const Text(
                          'Limpiar',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.purpleAccent,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

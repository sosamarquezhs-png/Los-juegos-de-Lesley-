import 'package:flutter/material.dart';
import 'pintar.dart';
import 'sumar.dart';
import 'saltar.dart';
import 'creditos.dart';

void main() {
  runApp(const LesleyApp());
}

class LesleyApp extends StatelessWidget {
  const LesleyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lesley',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.pink,
        useMaterial3: true,
      ),
      home: const MenuPrincipal(),
    );
  }
}

class MenuPrincipal extends StatelessWidget {
  const MenuPrincipal({super.key});

  Widget _boton(BuildContext context, String texto, IconData icono,
      Color color, Widget pantalla) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      child: SizedBox(
        width: double.infinity,
        height: 90,
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
          ),
          icon: Icon(icono, size: 40),
          label: Text(texto, style: const TextStyle(fontSize: 26)),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => pantalla),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF3E0),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Text(
                  'Lesley',
                  style: TextStyle(
                    fontSize: 56,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink,
                  ),
                ),
                const SizedBox(height: 20),
                _boton(context, 'Pintar animales', Icons.brush,
                    Colors.orange, const PintarAnimales()),
                _boton(context, 'Sumar', Icons.add_circle,
                    Colors.green, const SumarJuego()),
                _boton(context, 'Saltar', Icons.arrow_upward,
                    Colors.blue, const SaltarJuego()),
                _boton(context, 'Créditos', Icons.favorite,
                    Colors.purple, const Creditos()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

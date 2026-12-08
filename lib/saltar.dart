import 'dart:math';
import 'package:flutter/material.dart';

class SaltarJuego extends StatefulWidget {
  const SaltarJuego({super.key});

  @override
  State<SaltarJuego> createState() => _SaltarJuegoState();
}

class _SaltarJuegoState extends State<SaltarJuego> {
  int nivel = 0;
  bool arriba = false;
  bool ocupado = false;

  Future<void> _saltar() async {
    if (ocupado) return;
    ocupado = true;
    setState(() => arriba = true);
    await Future.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    setState(() {
      arriba = false;
      nivel++;
    });
    await Future.delayed(const Duration(milliseconds: 600));
    ocupado = false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE1F5FE),
      appBar: AppBar(title: const Text('Saltar')),
      body: Column(
        children: [
          const SizedBox(height: 12),
          Text('Nivel: $nivel', style: const TextStyle(fontSize: 32)),
          Expanded(
            child: LayoutBuilder(
              builder: (context, c) {
                final maxSalto = max(c.maxHeight - 110, 0.0);
                final salto = min(30.0 + nivel * 30.0, maxSalto);
                return Stack(
                  children: [
                    AnimatedPositioned(
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.easeOut,
                      bottom: arriba ? salto : 0,
                      left: c.maxWidth / 2 - 45,
                      child: const Text('🐸', style: TextStyle(fontSize: 80)),
                    ),
                  ],
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              height: 90,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                onPressed: _saltar,
                child: const Text('¡Saltar!', style: TextStyle(fontSize: 36)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

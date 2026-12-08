import 'dart:math';
import 'package:flutter/material.dart';

class SumarJuego extends StatefulWidget {
  const SumarJuego({super.key});

  @override
  State<SumarJuego> createState() => _SumarJuegoState();
}

class _SumarJuegoState extends State<SumarJuego> {
  final Random _r = Random();
  int a = 1;
  int b = 1;
  int aciertos = 0;
  List<int> opciones = [];
  String mensaje = '';
  bool esperando = false;

  @override
  void initState() {
    super.initState();
    _nueva();
  }

  void _nueva() {
    a = _r.nextInt(5) + 1;
    b = _r.nextInt(5) + 1;
    final set = <int>{a + b};
    while (set.length < 3) {
      set.add(_r.nextInt(10) + 1);
    }
    opciones = set.toList()..shuffle(_r);
    mensaje = '';
    esperando = false;
  }

  void _elegir(int n) {
    if (esperando) return;
    if (n == a + b) {
      setState(() {
        aciertos++;
        mensaje = '¡Muy bien!';
        esperando = true;
      });
      Future.delayed(const Duration(milliseconds: 1000), () {
        if (mounted) setState(_nueva);
      });
    } else {
      setState(() => mensaje = 'Intenta otra vez');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F5E9),
      appBar: AppBar(title: const Text('Sumar')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Aciertos: $aciertos', style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 30),
            Text(
              '$a + $b = ?',
              style: const TextStyle(fontSize: 72, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: opciones.map((n) {
                return Padding(
                  padding: const EdgeInsets.all(8),
                  child: SizedBox(
                    width: 90,
                    height: 90,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      onPressed: () => _elegir(n),
                      child: Text('$n', style: const TextStyle(fontSize: 40)),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 30),
            Text(mensaje, style: const TextStyle(fontSize: 30)),
          ],
        ),
      ),
    );
  }
}

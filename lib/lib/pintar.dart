import 'package:flutter/material.dart';

class PintarAnimales extends StatefulWidget {
  const PintarAnimales({super.key});

  @override
  State<PintarAnimales> createState() => _PintarAnimalesState();
}

class _PintarAnimalesState extends State<PintarAnimales> {
  final List<Color> colores = [
    Colors.red,
    Colors.orange,
    Colors.yellow,
    Colors.green,
    Colors.blue,
    Colors.purple,
    Colors.pink,
    Colors.brown,
  ];

  Color actual = Colors.red;

  final Map<String, Color> partes = {
    'cuerpo': Colors.white,
    'colita': Colors.white,
    'orejaIzq': Colors.white,
    'orejaDer': Colors.white,
    'cabeza': Colors.white,
  };

  Widget _parte(String id, double left, double top, double w, double h,
      {double radio = 100}) {
    return Positioned(
      left: left,
      top: top,
      child: GestureDetector(
        onTap: () => setState(() => partes[id] = actual),
        child: Container(
          width: w,
          height: h,
          decoration: BoxDecoration(
            color: partes[id],
            borderRadius: BorderRadius.circular(radio),
            border: Border.all(color: Colors.black, width: 4),
          ),
        ),
      ),
    );
  }

  Widget _decoracion(double left, double top, double w, double h) {
    return Positioned(
      left: left,
      top: top,
      child: IgnorePointer(
        child: Container(
          width: w,
          height: h,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(50),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pintar animales')),
      body: Column(
        children: [
          const SizedBox(height: 12),
          const Text(
            'Toca un color y luego el gatito',
            style: TextStyle(fontSize: 22),
          ),
          Expanded(
            child: Center(
              child: FittedBox(
                child: SizedBox(
                  width: 300,
                  height: 360,
                  child: Stack(
                    children: [
                      _parte('cuerpo', 70, 180, 160, 170, radio: 70),
                      _parte('colita', 215, 280, 70, 30, radio: 20),
                      _parte('orejaIzq', 50, 20, 70, 80, radio: 25),
                      _parte('orejaDer', 180, 20, 70, 80, radio: 25),
                      _parte('cabeza', 55, 60, 190, 150, radio: 80),
                      _decoracion(105, 115, 26, 26),
                      _decoracion(170, 115, 26, 26),
                      _decoracion(138, 150, 24, 18),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 10,
            runSpacing: 10,
            children: colores.map((c) {
              return GestureDetector(
                onTap: () => setState(() => actual = c),
                child: Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: c,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: actual == c ? Colors.black : Colors.white,
                      width: 4,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: () => setState(() {
              partes.updateAll((k, v) => Colors.white);
            }),
            icon: const Icon(Icons.refresh),
            label: const Text('Borrar todo'),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

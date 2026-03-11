import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio15 extends StatefulWidget {
  const Ejercicio15({super.key});

  @override
  State<Ejercicio15> createState() => _Ejercicio15State();
}

class _Ejercicio15State extends State<Ejercicio15> {

  String resultado = '';

  void calcular() {

    int suma = 0;
    int producto = 1;

    for (int x = 20; x <= 30; x += 2) {

      suma += x;
      producto *= x;

    }

    setState(() {

      resultado =
          'Rango: números pares del 20 al 30\n'
          'Suma: $suma\n'
          'Producto: $producto';

    });

  }

  @override
  Widget build(BuildContext context) {
    return ExercisePageScaffold(
      title: 'Ejercicio 15',
      subtitle: 'Suma y producto de números pares (20-30)',
      children: [
        const SizedBox(height: 24),
        PrimaryButton(
          label: 'Calcular',
          icon: Icons.calculate,
          onPressed: calcular,
        ),
        const SizedBox(height: 24),
        ResultCard(
          result: resultado,
          isError: false,
          icon: resultado.isNotEmpty ? Icons.check_circle : null,
        ),
      ],
    );
  }
}
import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio26 extends StatefulWidget {
  const Ejercicio26({super.key});

  @override
  State<Ejercicio26> createState() => _Ejercicio26State();
}

class _Ejercicio26State extends State<Ejercicio26> {

  final TextEditingController numeroController = TextEditingController();

  String resultado = '';

  void calcular() {

    int? numero = int.tryParse(numeroController.text);

    if (numero == null) {
      setState(() {
        resultado = 'Ingrese un número válido';
      });
      return;
    }

    if (numero < 8) {
      setState(() {
        resultado = 'Error: el número debe ser mayor o igual a 8';
      });
      return;
    }

    int suma = 0;

    for (int x = 8; x <= numero; x++) {
      suma += x;
    }

    setState(() {
      resultado =
          'La suma de la serie desde 8 hasta $numero es: $suma';
    });

  }

  @override
  void dispose() {
    numeroController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return ExercisePageScaffold(
      title: 'Ejercicio 26',
      subtitle: 'Calcular la suma desde 8 hasta N',
      children: [
        CustomTextField(
          controller: numeroController,
          label: 'Numero N',
          hint: 'Ej: 20',
          keyboardType: TextInputType.number,
          icon: Icons.numbers,
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          label: 'Calcular Suma',
          icon: Icons.calculate,
          onPressed: calcular,
        ),
        const SizedBox(height: 24),
        ResultCard(
          result: resultado,
          isError: resultado.contains('Error'),
          icon: resultado.isNotEmpty ? Icons.check_circle : null,
        ),
      ],
    );
  }
}
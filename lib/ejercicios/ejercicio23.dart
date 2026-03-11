import 'dart:math';
import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio23 extends StatefulWidget {
  const Ejercicio23({super.key});

  @override
  State<Ejercicio23> createState() => _Ejercicio23State();
}

class _Ejercicio23State extends State<Ejercicio23> {
  final TextEditingController catetoAController = TextEditingController();
  final TextEditingController catetoBController = TextEditingController();

  String resultado = '';

  void calcularHipotenusa() {
    double? a = double.tryParse(catetoAController.text);
    double? b = double.tryParse(catetoBController.text);

    if (a == null || b == null) {
      setState(() {
        resultado = 'Ingrese valores válidos';
      });
      return;
    }

    double hipotenusa = sqrt(pow(a, 2) + pow(b, 2));

    setState(() {
      resultado = 'La hipotenusa es: ${hipotenusa.toStringAsFixed(2)}';
    });
  }

  @override
  void dispose() {
    catetoAController.dispose();
    catetoBController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExercisePageScaffold(
      title: 'Ejercicio 23',
      subtitle: 'Calcular hipotenusa',  
      children: [
        CustomTextField(
          controller: catetoAController,
          label: 'Primer cateto',
          hint: 'Ej: 3',
          keyboardType: TextInputType.number,
          icon: Icons.straighten,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: catetoBController,
          label: 'Segundo cateto',
          hint: 'Ej: 4',
          keyboardType: TextInputType.number,
          icon: Icons.straighten,
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          label: 'Calcular Hipotenusa',
          icon: Icons.calculate,
          onPressed: calcularHipotenusa,
        ),
        const SizedBox(height: 24),
        ResultCard(
          result: resultado,
          isError: resultado.contains('Ingrese'),
          icon: resultado.isNotEmpty ? Icons.check_circle : null,
        ),
      ],
    );
  }
}
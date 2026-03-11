import 'dart:math';
import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio18 extends StatefulWidget {
  const Ejercicio18({super.key});

  @override
  State<Ejercicio18> createState() => _Ejercicio18State();
}

class _Ejercicio18State extends State<Ejercicio18> {
  final TextEditingController aController = TextEditingController();
  final TextEditingController bController = TextEditingController();
  final TextEditingController cController = TextEditingController();

  String resultado = '';

  void calcularSoluciones() {
    double? a = double.tryParse(aController.text);
    double? b = double.tryParse(bController.text);
    double? c = double.tryParse(cController.text);

    if (a == null || b == null || c == null) {
      setState(() {
        resultado = 'Ingrese coeficientes válidos';
      });
      return;
    }

    if (a == 0) {
      setState(() {
        resultado = "No es una ecuación cuadrática, 'a' debe ser diferente de 0";
      });
      return;
    }

    double discriminante = (b * b) - (4 * a * c);

    if (discriminante > 0) {
      double x1 = (-b + sqrt(discriminante)) / (2 * a);
      double x2 = (-b - sqrt(discriminante)) / (2 * a);

      setState(() {
        resultado =
            'El discriminante es positivo.\n'
            'x1 = ${x1.toStringAsFixed(2)}\n'
            'x2 = ${x2.toStringAsFixed(2)}';
      });
    } else if (discriminante == 0) {
      double x = -b / (2 * a);

      setState(() {
        resultado =
            'El discriminante es 0.\n'
            'La solución es: ${x.toStringAsFixed(2)}';
      });
    } else {
      double parteReal = -b / (2 * a);
      double parteImaginaria = sqrt(-discriminante) / (2 * a);

      setState(() {
        resultado =
            'El discriminante es negativo.\n'
            'Raíces imaginarias:\n'
            'x1 = ${parteReal.toStringAsFixed(3)} + ${parteImaginaria.toStringAsFixed(3)}i\n'
            'x2 = ${parteReal.toStringAsFixed(3)} - ${parteImaginaria.toStringAsFixed(3)}i';
      });
    }
  }

  @override
  void dispose() {
    aController.dispose();
    bController.dispose();
    cController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExercisePageScaffold(
      title: 'Ejercicio 18',
      subtitle: 'Resolver ecuación cuadrática ax² + bx + c = 0',
      children: [
        CustomTextField(
          controller: aController,
          label: 'Coeficiente a',
          hint: 'Ej: 1',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.numbers,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: bController,
          label: 'Coeficiente b',
          hint: 'Ej: -5',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.numbers,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: cController,
          label: 'Coeficiente c',
          hint: 'Ej: 6',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.numbers,
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          label: 'Calcular Soluciones',
          icon: Icons.calculate,
          onPressed: calcularSoluciones,
        ),
        const SizedBox(height: 24),
        ResultCard(
          result: resultado,
          isError: resultado.contains('Ingrese') || resultado.contains('No es'),
          icon: resultado.isNotEmpty ? Icons.check_circle : null,
        ),
      ],
    );
  }
}
import 'dart:math';
import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio22 extends StatefulWidget {
  const Ejercicio22({super.key});

  @override
  State<Ejercicio22> createState() => _Ejercicio22State();
}

class _Ejercicio22State extends State<Ejercicio22> {
  final TextEditingController ladoAController = TextEditingController();
  final TextEditingController ladoBController = TextEditingController();
  final TextEditingController ladoCController = TextEditingController();

  String resultado = '';

  void calcularArea() {
    double? a = double.tryParse(ladoAController.text);
    double? b = double.tryParse(ladoBController.text);
    double? c = double.tryParse(ladoCController.text);

    if (a == null || b == null || c == null) {
      setState(() {
        resultado = 'Ingrese valores válidos';
      });
      return;
    }

    double s = (a + b + c) / 2;

    double area = sqrt(s * (s - a) * (s - b) * (s - c));

    setState(() {
      resultado = 'El área del triángulo es: ${area.toStringAsFixed(2)}';
    });
  }

  @override
  void dispose() {
    ladoAController.dispose();
    ladoBController.dispose();
    ladoCController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExercisePageScaffold(
      title: 'Ejercicio 22',
      subtitle: 'Calcular area del triangulo',
      children: [
        CustomTextField(
          controller: ladoAController,
          label: 'Lado A',
          hint: 'Ej: 3',
          keyboardType: TextInputType.number,
          icon: Icons.straighten,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: ladoBController,
          label: 'Lado B',
          hint: 'Ej: 4',
          keyboardType: TextInputType.number,
          icon: Icons.straighten,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: ladoCController,
          label: 'Lado C',
          hint: 'Ej: 5',
          keyboardType: TextInputType.number,
          icon: Icons.straighten,
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          label: 'Calcular Area',
          icon: Icons.calculate,
          onPressed: calcularArea,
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
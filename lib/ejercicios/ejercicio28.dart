import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio28 extends StatefulWidget {
  const Ejercicio28({super.key});

  @override
  State<Ejercicio28> createState() => _Ejercicio28State();
}

class _Ejercicio28State extends State<Ejercicio28> {

  final TextEditingController nota1Controller = TextEditingController();
  final TextEditingController nota2Controller = TextEditingController();

  String resultado = '';

  void calcularPromedio() {

    double? nota1 = double.tryParse(nota1Controller.text);
    double? nota2 = double.tryParse(nota2Controller.text);

    if (nota1 == null || nota2 == null) {
      setState(() {
        resultado = 'Ingrese notas válidas';
      });
      return;
    }

    if (nota1 < 0 || nota1 > 20 || nota2 < 0 || nota2 > 20) {
      setState(() {
        resultado = 'ERROR: Las notas deben estar entre 0 y 20';
      });
      return;
    }

    double promedio = (nota1 + nota2) / 2;

    if (promedio >= 10.5) {
      setState(() {
        resultado =
            'Promedio: ${promedio.toStringAsFixed(2)}\nAPROBADO';
      });
    } else {
      setState(() {
        resultado =
            'Promedio: ${promedio.toStringAsFixed(2)}\nDESAPROBADO';
      });
    }
  }

  @override
  void dispose() {
    nota1Controller.dispose();
    nota2Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return ExercisePageScaffold(
      title: 'Ejercicio 28',
      subtitle: 'Ingrese dos notas (0 - 20)',
      children: [
        CustomTextField(
          controller: nota1Controller,
          label: 'Nota 1',
          hint: 'Ej: 15',
          keyboardType: TextInputType.number,
          icon: Icons.grade,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: nota2Controller,
          label: 'Nota 2',
          hint: 'Ej: 18',
          keyboardType: TextInputType.number,
          icon: Icons.grade,
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          label: 'Calcular Promedio',
          icon: Icons.calculate,
          onPressed: calcularPromedio,
        ),
        const SizedBox(height: 24),
        ResultCard(
          result: resultado,
          isError: resultado.contains('ERROR') || resultado.contains('Ingrese'),
          icon: resultado.isNotEmpty ? Icons.check_circle : null,
        ),
      ],
    );
  }
}
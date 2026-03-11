import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio8 extends StatefulWidget {
  const Ejercicio8({super.key});

  @override
  State<Ejercicio8> createState() => _Ejercicio8State();
}

class _Ejercicio8State extends State<Ejercicio8> {

  final TextEditingController horasController = TextEditingController();
  final TextEditingController tarifaController = TextEditingController();

  String resultado = '';

  void calcularSalario() {

    double? horas = double.tryParse(horasController.text);
    double? tarifa = double.tryParse(tarifaController.text);

    if (horas == null || tarifa == null) {
      setState(() {
        resultado = 'Ingrese valores válidos';
      });
      return;
    }

    double salario = horas * tarifa;

    setState(() {
      resultado = 'El salario del trabajador es: ${salario.toStringAsFixed(2)}';
    });

  }

  @override
  void dispose() {
    horasController.dispose();
    tarifaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExercisePageScaffold(
      title: 'Ejercicio 8',
      subtitle: 'Cálculo de salario del trabajador',
      children: [
        CustomTextField(
          controller: horasController,
          label: 'Horas trabajadas',
          hint: 'Ej: 40',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.schedule,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: tarifaController,
          label: 'Tarifa por hora',
          hint: 'Ej: 15.50',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.attach_money,
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          label: 'Calcular Salario',
          icon: Icons.calculate,
          onPressed: calcularSalario,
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
import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio1 extends StatefulWidget {
  const Ejercicio1({super.key});

  @override
  State<Ejercicio1> createState() => _Ejercicio1State();
}

class _Ejercicio1State extends State<Ejercicio1> {
  final TextEditingController horasController = TextEditingController();
  final TextEditingController tarifaController = TextEditingController();

  String resultado = '';

  void calcularSalario() {
    double? horasTrabajadas = double.tryParse(horasController.text);
    double? tarifa = double.tryParse(tarifaController.text);

    if (horasTrabajadas == null || tarifa == null) {
      setState(() {
        resultado = 'Por favor, ingresa valores válidos.';
      });
      return;
    }

    if (horasTrabajadas < 0) {
      setState(() {
        resultado = 'Las horas trabajadas no pueden ser negativas.';
      });
      return;
    }

    double salario;

    if (horasTrabajadas <= 40) {
      salario = horasTrabajadas * tarifa;
    } else {
      double horasExtra = horasTrabajadas - 40;
      double tarifaExtra = tarifa + 0.5 * tarifa;
      salario = (40 * tarifa) + (horasExtra * tarifaExtra);
    }

    setState(() {
      resultado = 'El salario es: \$${salario.toStringAsFixed(2)}';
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
      title: 'Ejercicio 1',
      subtitle: 'Cálculo de salario con horas extras',
      children: [
        CustomTextField(
          controller: horasController,
          label: 'Horas trabajadas',
          hint: 'Ej: 45',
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
          isError: resultado.contains('Error') || resultado.contains('Por favor'),
          icon: resultado.isNotEmpty ? Icons.check_circle : null,
        ),
      ],
    );
  }
}
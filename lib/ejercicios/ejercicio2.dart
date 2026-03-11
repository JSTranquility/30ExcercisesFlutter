import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio2 extends StatefulWidget {
  const Ejercicio2({super.key});

  @override
  State<Ejercicio2> createState() => _Ejercicio2State();
}

class _Ejercicio2State extends State<Ejercicio2> {
  final TextEditingController sueldoController = TextEditingController();

  String resultado = '';

  void calcularDescuento() {
    double? sueldo = double.tryParse(sueldoController.text);

    if (sueldo == null) {
      setState(() {
        resultado = 'Por favor, ingresa un sueldo válido.';
      });
      return;
    }

    if (sueldo < 0) {
      setState(() {
        resultado = 'Error: el sueldo no puede ser negativo.';
      });
      return;
    }

    double descuento = 0;
    double sueldoNeto = 0;

    if (sueldo <= 1000) {
      descuento = sueldo * 0.10;
      sueldoNeto = sueldo - descuento;
    } else if (sueldo <= 2000) {
      descuento = ((sueldo - 1000) * 0.05) + (1000 * 0.10);
      sueldoNeto = sueldo - descuento;
    } else {
      descuento = ((sueldo - 2000) * 0.03) + (1000 * 0.05) + (1000 * 0.10);
      sueldoNeto = sueldo - descuento;
    }

    setState(() {
      resultado =
          'Descuento: \$${descuento.toStringAsFixed(2)}\n'
          'Sueldo neto: \$${sueldoNeto.toStringAsFixed(2)}';
    });
  }

  @override
  void dispose() {
    sueldoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExercisePageScaffold(
      title: 'Ejercicio 2',
      subtitle: 'Cálculo de descuentos escalonados',
      children: [
        CustomTextField(
          controller: sueldoController,
          label: 'Sueldo',
          hint: 'Ej: 1500.00',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.attach_money,
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          label: 'Calcular Descuento',
          icon: Icons.calculate,
          onPressed: calcularDescuento,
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
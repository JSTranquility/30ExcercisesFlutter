import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio3 extends StatefulWidget {
  const Ejercicio3({super.key});

  @override
  State<Ejercicio3> createState() => _Ejercicio3State();
}

class _Ejercicio3State extends State<Ejercicio3> {

  final TextEditingController montoController = TextEditingController();

  String resultado = '';

  void calcularDescuento() {

    double? monto = double.tryParse(montoController.text);

    if (monto == null) {
      setState(() {
        resultado = 'Ingrese un monto válido';
      });
      return;
    }

    if (monto < 0) {
      setState(() {
        resultado = 'Error: el monto no puede ser negativo';
      });
      return;
    }

    double descuento;

    if (monto > 100) {
      descuento = monto * 0.10;
    } else {
      descuento = monto * 0.02;
    }

    setState(() {
      resultado =
      'Monto: ${monto.toStringAsFixed(2)}\n'
      'Descuento: ${descuento.toStringAsFixed(2)}';
    });

  }

  @override
  void dispose() {
    montoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExercisePageScaffold(
      title: 'Ejercicio 3',
      subtitle: 'Calcular descuento según monto',
      children: [
        CustomTextField(
          controller: montoController,
          label: 'Monto',
          hint: 'Ej: 150.00',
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
          isError: resultado.contains('Error'),
          icon: resultado.isNotEmpty ? Icons.check_circle : null,
        ),
      ],
    );
  }
}
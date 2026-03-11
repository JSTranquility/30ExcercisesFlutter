import 'dart:math';
import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio20 extends StatefulWidget {
  const Ejercicio20({super.key});

  @override
  State<Ejercicio20> createState() => _Ejercicio20State();
}

class _Ejercicio20State extends State<Ejercicio20> {

  final TextEditingController numeroController = TextEditingController();

  int proceso = 1;
  String resultado = '';
  bool terminado = false;

  void calcular() {

    double? numero = double.tryParse(numeroController.text);

    if (numero == null) {
      setState(() {
        resultado = 'Ingrese un número válido';
      });
      return;
    }

    if (numero == 0) {
      setState(() {
        terminado = true;
        resultado = 'FINAL DEL PROCESO';
      });
      return;
    }

    double cubo = pow(numero, 3).toDouble();
    double raiz = sqrt(numero);

    setState(() {
      resultado =
          'PROCESO N°$proceso\n'
          'El cubo es: ${cubo.toStringAsFixed(2)}\n'
          'La raíz cuadrada es: ${raiz.toStringAsFixed(2)}';

      proceso++;
    });

    numeroController.clear();
  }

  void reiniciar() {
    setState(() {
      proceso = 1;
      resultado = '';
      terminado = false;
    });

    numeroController.clear();
  }

  @override
  void dispose() {
    numeroController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExercisePageScaffold(
      title: 'Ejercicio 20',
      subtitle: 'Ingrese números hasta escribir 0',
      children: [
        CustomTextField(
          controller: numeroController,
          label: 'Número',
          hint: 'Ej: 27 (o 0 para terminar)',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.numbers,
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          label: 'Calcular',
          icon: Icons.calculate,
          onPressed: terminado ? null : calcular,
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: 'Reiniciar',
          icon: Icons.refresh,
          onPressed: reiniciar,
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
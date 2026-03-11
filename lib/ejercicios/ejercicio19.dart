import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio19 extends StatefulWidget {
  const Ejercicio19({super.key});

  @override
  State<Ejercicio19> createState() => _Ejercicio19State();
}

class _Ejercicio19State extends State<Ejercicio19> {
  final TextEditingController num1Controller = TextEditingController();
  final TextEditingController num2Controller = TextEditingController();

  int proceso = 1;
  String resultado = '';

  void calcularOperacion() {
    double? num1 = double.tryParse(num1Controller.text);
    double? num2 = double.tryParse(num2Controller.text);

    if (num1 == null || num2 == null) {
      setState(() {
        resultado = 'Ingrese números válidos';
      });
      return;
    }

    double suma = num1 + num2;
    double resta = num1 - num2;
    double multiplicacion = num1 * num2;

    String divisionTexto;
    if (num2 == 0) {
      divisionTexto = 'No se puede dividir entre 0';
    } else {
      double division = num1 / num2;
      divisionTexto = division.toStringAsFixed(2);
    }

    int procesoActual = proceso;

    setState(() {
      resultado =
          'PROCESO N°$procesoActual\n'
          'La suma es: ${suma.toStringAsFixed(2)}\n'
          'La resta es: ${resta.toStringAsFixed(2)}\n'
          'La multiplicación es: ${multiplicacion.toStringAsFixed(2)}\n'
          'La división es: $divisionTexto';

      if (proceso < 10) {
        proceso++;
      } else {
        proceso = 11;
      }
    });

    num1Controller.clear();
    num2Controller.clear();
  }

  void reiniciar() {
    setState(() {
      proceso = 1;
      resultado = '';
    });

    num1Controller.clear();
    num2Controller.clear();
  }

  @override
  void dispose() {
    num1Controller.dispose();
    num2Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool procesoFinalizado = proceso > 10;

    return ExercisePageScaffold(
      title: 'Ejercicio 19',
      subtitle: 'Operaciones básicas (10 procesos)',
      children: [
        Text(
          procesoFinalizado
              ? 'Final del proceso'
              : 'Proceso actual: $proceso de 10',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 24),
        CustomTextField(
          controller: num1Controller,
          label: 'Primer número',
          hint: 'Ej: 10.5',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.numbers,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: num2Controller,
          label: 'Segundo número',
          hint: 'Ej: 5.25',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.numbers,
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          label: 'Calcular',
          icon: Icons.calculate,
          onPressed: procesoFinalizado ? null : calcularOperacion,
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
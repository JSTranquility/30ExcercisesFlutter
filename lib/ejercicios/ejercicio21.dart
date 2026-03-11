import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio21 extends StatefulWidget {
  const Ejercicio21({super.key});

  @override
  State<Ejercicio21> createState() => _Ejercicio21State();
}

class _Ejercicio21State extends State<Ejercicio21> {

  final TextEditingController num1Controller = TextEditingController();
  final TextEditingController num2Controller = TextEditingController();

  int proceso = 1;
  bool terminado = false;
  String resultado = '';

  void calcular() {

    double? num1 = double.tryParse(num1Controller.text);

    if (num1 == null) {
      setState(() {
        resultado = 'Ingrese números válidos';
      });
      return;
    }

    if (num1 == 0) {
      setState(() {
        terminado = true;
        resultado = 'FINAL DEL PROCESO';
      });
      return;
    }

    double? num2 = double.tryParse(num2Controller.text);

    if (num2 == null) {
      setState(() {
        resultado = 'Ingrese el segundo número';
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

    setState(() {
      resultado =
          'PROCESO N°$proceso\n'
          'La suma es: ${suma.toStringAsFixed(2)}\n'
          'La resta es: ${resta.toStringAsFixed(2)}\n'
          'La multiplicación es: ${multiplicacion.toStringAsFixed(2)}\n'
          'La división es: $divisionTexto';

      proceso++;
    });

    num1Controller.clear();
    num2Controller.clear();
  }

  void reiniciar() {

    setState(() {
      proceso = 1;
      terminado = false;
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

    return ExercisePageScaffold(
      title: 'Ejercicio 21',
      subtitle: 'Operaciones con dos numeros',
      children: [
        CustomTextField(
          controller: num1Controller,
          label: 'Primer numero',
          hint: 'Ej: 15',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.numbers,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: num2Controller,
          label: 'Segundo numero',
          hint: 'Ej: 8',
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
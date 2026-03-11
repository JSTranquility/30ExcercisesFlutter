import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio10 extends StatefulWidget {
  const Ejercicio10({super.key});

  @override
  State<Ejercicio10> createState() => _Ejercicio10State();
}

class _Ejercicio10State extends State<Ejercicio10> {

  final TextEditingController numeroController = TextEditingController();

  String resultado = '';

  void calcularSumaDigitos() {

    int? numero = int.tryParse(numeroController.text);

    if (numero == null) {
      setState(() {
        resultado = 'Ingrese un número válido';
      });
      return;
    }

    int suma = 0;
    int residuo;

    int num = numero.abs(); // por si ingresan negativo

    while (num != 0) {

      residuo = num % 10;

      suma = suma + residuo;

      num = num ~/ 10;

    }

    setState(() {
      resultado = 'La suma de los dígitos es: $suma';
    });

  }

  @override
  void dispose() {
    numeroController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExercisePageScaffold(
      title: 'Ejercicio 10',
      subtitle: 'Suma de dígitos de un número',
      children: [
        CustomTextField(
          controller: numeroController,
          label: 'Número',
          hint: 'Ej: 12345',
          keyboardType: TextInputType.number,
          icon: Icons.numbers,
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          label: 'Calcular Suma',
          icon: Icons.calculate,
          onPressed: calcularSumaDigitos,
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
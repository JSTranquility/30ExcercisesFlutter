import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio13 extends StatefulWidget {
  const Ejercicio13({super.key});

  @override
 State<Ejercicio13> createState() => _Ejercicio13State();
}

class _Ejercicio13State extends State<Ejercicio13> {

  final TextEditingController numeroController = TextEditingController();

  String resultado = '';

  void calcularFactorial() {

    int? numero = int.tryParse(numeroController.text);

    if (numero == null || numero < 0) {
      setState(() {
        resultado = 'Ingrese un número válido mayor o igual a 0';
      });
      return;
    }

    int factorial = 1;

    for (int i = 1; i <= numero; i++) {
      factorial *= i;
    }

    setState(() {
      resultado = '$numero! = $factorial';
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
      title: 'Ejercicio 13',
      subtitle: 'Calcular el factorial de un número',
      children: [
        CustomTextField(
          controller: numeroController,
          label: 'Número',
          hint: 'Ej: 5',
          keyboardType: TextInputType.number,
          icon: Icons.numbers,
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          label: 'Calcular Factorial',
          icon: Icons.calculate,
          onPressed: calcularFactorial,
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
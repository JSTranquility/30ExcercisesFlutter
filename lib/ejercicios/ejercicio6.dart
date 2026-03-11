import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio6 extends StatefulWidget {
  const Ejercicio6({super.key});

  @override
  State<Ejercicio6> createState() => _Ejercicio6State();
}

class _Ejercicio6State extends State<Ejercicio6> {

  final TextEditingController numeroController = TextEditingController();

  String resultado = '';
  String listaNumeros = '';

  void calcularSuma() {

    int? numero = int.tryParse(numeroController.text);

    if (numero == null) {
      setState(() {
        resultado = 'Ingrese un número válido';
        listaNumeros = '';
      });
      return;
    }

    if (numero <= 0) {
      setState(() {
        resultado = 'El número debe ser mayor que 0';
        listaNumeros = '';
      });
      return;
    }

    int suma = 0;
    String numeros = '';

    for (int x = 1; x <= numero; x++) {

      suma = suma + x;

      numeros += '$x\n';

    }

    setState(() {
      listaNumeros = numeros;
      resultado = 'La suma de la serie es: $suma';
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
      title: 'Ejercicio 6',
      subtitle: 'Suma de los N primeros números naturales',
      children: [
        CustomTextField(
          controller: numeroController,
          label: 'Número N',
          hint: 'Ej: 10',
          keyboardType: TextInputType.number,
          icon: Icons.numbers,
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          label: 'Calcular Suma',
          icon: Icons.calculate,
          onPressed: calcularSuma,
        ),
        const SizedBox(height: 24),
        if (listaNumeros.isNotEmpty)
          Text(
            listaNumeros,
            style: const TextStyle(fontSize: 14),
          ),
        ResultCard(
          result: resultado,
          isError: resultado.contains('El número'),
          icon: resultado.isNotEmpty ? Icons.check_circle : null,
        ),
      ],
    );
  }
}
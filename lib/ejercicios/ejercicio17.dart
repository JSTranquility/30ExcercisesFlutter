import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio17 extends StatefulWidget {
  const Ejercicio17({super.key});

  @override
  State<Ejercicio17> createState() => _Ejercicio17State();
}

class _Ejercicio17State extends State<Ejercicio17> {
  final TextEditingController numeroController = TextEditingController();

  String resultado = '';

  void verificarNumero() {
    double? numero = double.tryParse(numeroController.text);

    if (numero == null) {
      setState(() {
        resultado = 'Ingrese un número válido';
      });
      return;
    }

    double parteEntera = numero.truncateToDouble();

    if (numero == parteEntera) {
      setState(() {
        resultado = 'No tiene parte fraccionaria';
      });
    } else {
      setState(() {
        resultado = 'Tiene parte fraccionaria';
      });
    }
  }

  @override
  void dispose() {
    numeroController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExercisePageScaffold(
      title: 'Ejercicio 17',
      subtitle: 'Determinar si un número tiene parte fraccionaria',
      children: [
        CustomTextField(
          controller: numeroController,
          label: 'Número',
          hint: 'Ej: 15.5',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.numbers,
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          label: 'Verificar',
          icon: Icons.check,
          onPressed: verificarNumero,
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
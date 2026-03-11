import 'dart:math';
import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio24 extends StatefulWidget {
  const Ejercicio24({super.key});

  @override
  State<Ejercicio24> createState() => _Ejercicio24State();
}

class _Ejercicio24State extends State<Ejercicio24> {

  final TextEditingController radioController = TextEditingController();

  String resultado = '';

  void calcular() {

    double? radio = double.tryParse(radioController.text);

    if (radio == null) {
      setState(() {
        resultado = 'Ingrese un valor válido';
      });
      return;
    }

    double longitud = 2 * pi * radio;
    double area = pi * pow(radio, 2);
    double volumen = (4/3) * pi * pow(radio, 3);

    setState(() {
      resultado =
          'Longitud de la circunferencia: ${longitud.toStringAsFixed(2)}\n'
          'Área del círculo: ${area.toStringAsFixed(2)}\n'
          'Volumen de la esfera: ${volumen.toStringAsFixed(2)}';
    });

  }

  @override
  void dispose() {
    radioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return ExercisePageScaffold(
      title: 'Ejercicio 24',
      subtitle: 'Ingrese el radio',
      children: [
        CustomTextField(
          controller: radioController,
          label: 'Radio',
          hint: 'Ej: 5',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.circle,
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          label: 'Calcular',
          icon: Icons.calculate,
          onPressed: calcular,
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
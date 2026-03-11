import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio16 extends StatefulWidget {
  const Ejercicio16({super.key});

  @override
  State<Ejercicio16> createState() => _Ejercicio16State();
}

class _Ejercicio16State extends State<Ejercicio16> {
  final TextEditingController caracterController = TextEditingController();

  String resultado = '';
  bool encontrada = false;

  bool esVocal(String c) {
    c = c.toLowerCase();
    return c == 'a' || c == 'e' || c == 'i' || c == 'o' || c == 'u';
  }

  void verificarCaracter() {
    String caracter = caracterController.text.trim();

    if (caracter.isEmpty) {
      setState(() {
        resultado = 'Ingrese un carácter';
      });
      return;
    }

    if (encontrada) {
      setState(() {
        resultado = 'Ya se encontró la primera vocal';
      });
      return;
    }

    if (esVocal(caracter[0])) {
      setState(() {
        encontrada = true;
        resultado = 'La primera vocal ingresada fue: ${caracter[0]}';
      });
    } else {
      setState(() {
        resultado = 'No es vocal, ingrese otro carácter';
      });
    }

    caracterController.clear();
  }

  void reiniciar() {
    setState(() {
      encontrada = false;
      resultado = '';
    });
    caracterController.clear();
  }

  @override
  void dispose() {
    caracterController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExercisePageScaffold(
      title: 'Ejercicio 16',
      subtitle: 'Ingrese caracteres hasta encontrar una vocal',
      children: [
        CustomTextField(
          controller: caracterController,
          label: 'Carácter',
          hint: 'Un carácter',
          keyboardType: TextInputType.text,
          icon: Icons.text_fields,
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: 'Verificar',
          icon: Icons.check,
          onPressed: verificarCaracter,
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
          isError: resultado.contains('No es') || resultado.contains('ya'),
          icon: resultado.isNotEmpty ? Icons.check_circle : null,
        ),
      ],
    );
  }
}
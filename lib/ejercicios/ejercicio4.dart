import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio4 extends StatefulWidget {
  const Ejercicio4({super.key});

  @override
  State<Ejercicio4> createState() => _Ejercicio4State();
}

class _Ejercicio4State extends State<Ejercicio4> {

  final TextEditingController segundosController = TextEditingController();

  String resultado = '';

  void calcularTiempo() {

    int? tiempoSegundos = int.tryParse(segundosController.text);

    if (tiempoSegundos == null) {
      setState(() {
        resultado = 'Ingrese un número válido';
      });
      return;
    }

    if (tiempoSegundos <= 0) {
      setState(() {
        resultado = 'La cantidad de segundos debe ser positiva';
      });
      return;
    }

    if (tiempoSegundos < 60) {

      int segundosRestantes = 60 - tiempoSegundos;

      setState(() {
        resultado =
            'Le faltan $segundosRestantes segundos para convertirse en 1 minuto';
      });

    } else {

      int minutos = tiempoSegundos ~/ 60;
      int segundosRestantes = tiempoSegundos % 60;

      setState(() {
        resultado =
            'Equivale a $minutos minutos y sobran $segundosRestantes segundos';
      });

    }

  }

  @override
  void dispose() {
    segundosController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExercisePageScaffold(
      title: 'Ejercicio 4',
      subtitle: 'Convertir segundos a minutos',
      children: [
        CustomTextField(
          controller: segundosController,
          label: 'Tiempo en segundos',
          hint: 'Ej: 120',
          keyboardType: TextInputType.number,
          icon: Icons.schedule,
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          label: 'Calcular',
          icon: Icons.calculate,
          onPressed: calcularTiempo,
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
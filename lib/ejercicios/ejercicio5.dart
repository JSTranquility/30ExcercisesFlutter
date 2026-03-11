import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio5 extends StatefulWidget {
  const Ejercicio5({super.key});

  @override
  State<Ejercicio5> createState() => _Ejercicio5State();
}

class _Ejercicio5State extends State<Ejercicio5> {

  final TextEditingController minutosController = TextEditingController();

  String resultado = '';

  void calcularTiempo() {

    int? tiempo = int.tryParse(minutosController.text);

    if (tiempo == null) {
      setState(() {
        resultado = 'Ingrese un número válido';
      });
      return;
    }

    if (tiempo < 0) {
      setState(() {
        resultado = 'El tiempo no puede ser negativo';
      });
      return;
    }

    int dias = tiempo ~/ 1440;
    int x = tiempo % 1440;

    int horas = x ~/ 60;
    int minutos = x % 60;

    setState(() {
      resultado =
          'Equivale a $dias días, $horas horas y $minutos minutos';
    });

  }

  @override
  void dispose() {
    minutosController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExercisePageScaffold(
      title: 'Ejercicio 5',
      subtitle: 'Convertir minutos a días, horas y minutos',
      children: [
        CustomTextField(
          controller: minutosController,
          label: 'Tiempo en minutos',
          hint: 'Ej: 1500',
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
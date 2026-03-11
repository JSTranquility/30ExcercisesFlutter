import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio12 extends StatefulWidget {
  const Ejercicio12({super.key});

  @override
  State<Ejercicio12> createState() => _Ejercicio12State();
}

class _Ejercicio12State extends State<Ejercicio12> {

  final TextEditingController numeroController = TextEditingController();

  int pares = 0;
  int impares = 0;
  int positivos = 0;
  int negativos = 0;
  int contador = 0;

  String resultado = '';

  void agregarNumero() {

    int? numero = int.tryParse(numeroController.text);

    if (numero == null) {
      setState(() {
        resultado = 'Ingrese un número válido';
      });
      return;
    }

    contador++;

    if (numero % 2 == 0) {
      pares++;
    } else {
      impares++;
    }

    if (numero > 0) {
      positivos++;
    } else {
      negativos++;
    }

    numeroController.clear();

    setState(() {
      resultado = 'Número $contador agregado';
    });

  }

  void calcularResultados() {

    if (contador == 0) {
      setState(() {
        resultado = 'Debe ingresar números primero';
      });
      return;
    }

    setState(() {

      resultado =
          'Cantidad de números pares: $pares\n'
          'Cantidad de números impares: $impares\n'
          'Cantidad de números positivos: $positivos\n'
          'Cantidad de números negativos: $negativos';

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
      title: 'Ejercicio 12',
      subtitle: 'Conteo de números (pares, impares, etc)',
      children: [
        CustomTextField(
          controller: numeroController,
          label: 'Número',
          hint: 'Ej: 42',
          keyboardType: TextInputType.number,
          icon: Icons.numbers,
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: 'Agregar Número',
          icon: Icons.add,
          onPressed: agregarNumero,
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: 'Mostrar Resultados',
          icon: Icons.calculate,
          onPressed: calcularResultados,
        ),
        const SizedBox(height: 24),
        ResultCard(
          result: resultado,
          isError: resultado.contains('Debe'),
          icon: resultado.isNotEmpty ? Icons.check_circle : null,
        ),
      ],
    );
  }
}
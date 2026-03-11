import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio14 extends StatefulWidget {
  const Ejercicio14({super.key});

  @override
  State<Ejercicio14> createState() => _Ejercicio14State();
}

class _Ejercicio14State extends State<Ejercicio14> {

  final TextEditingController numeroController = TextEditingController();

  int contador = 0;
  double suma = 0;

  String resultado = '';

  void agregarNumero() {

    double? numero = double.tryParse(numeroController.text);

    if (numero == null) {
      setState(() {
        resultado = 'Ingrese un número válido';
      });
      return;
    }

    suma += numero;
    contador++;

    numeroController.clear();

    setState(() {
      resultado = 'Número $contador agregado';
    });

  }

  void calcularMedia() {

    if (contador == 0) {
      setState(() {
        resultado = 'Debe ingresar números primero';
      });
      return;
    }

    double media = suma / contador;

    setState(() {

      resultado =
          'Cantidad de números: $contador\n'
          'Media: ${media.toStringAsFixed(2)}';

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
      title: 'Ejercicio 14',
      subtitle: 'Calcular media de números ingresados',
      children: [
        CustomTextField(
          controller: numeroController,
          label: 'Número',
          hint: 'Ej: 15.5',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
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
          label: 'Calcular Media',
          icon: Icons.calculate,
          onPressed: calcularMedia,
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
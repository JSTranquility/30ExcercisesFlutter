import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio25 extends StatefulWidget {
  const Ejercicio25({super.key});

  @override
  State<Ejercicio25> createState() => _Ejercicio25State();
}

class _Ejercicio25State extends State<Ejercicio25> {

  final TextEditingController consumoController = TextEditingController();

  int contador = 1;
  double total = 0;
  String resultado = '';

  void registrarConsumo() {

    double? consumo = double.tryParse(consumoController.text);

    if (consumo == null) {
      setState(() {
        resultado = 'Ingrese un consumo válido';
      });
      return;
    }

    double descuento = 0;

    if (consumo > 130) {
      descuento = consumo * 0.15;
    }

    consumo = consumo - descuento;

    total += consumo;

    setState(() {
      resultado =
          'Consumo registrado: ${consumo!.toStringAsFixed(2)}\n'
          'Total acumulado: ${total.toStringAsFixed(2)}';
      contador++;
    });

    consumoController.clear();
  }

  void reiniciar() {
    setState(() {
      contador = 1;
      total = 0;
      resultado = '';
    });

    consumoController.clear();
  }

  @override
  void dispose() {
    consumoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    bool terminado = contador > 130;

    return ExercisePageScaffold(
      title: 'Ejercicio 25',
      subtitle: 'Consumos del restaurante',
      children: [
        Text(
          terminado
              ? 'FIN DEL PROCESO'
              : 'Consumo N $contador de 130',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 24),
        CustomTextField(
          controller: consumoController,
          label: 'Consumo',
          hint: 'Ej: 85.50',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.attach_money,
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          label: 'Registrar Consumo',
          icon: Icons.add,
          onPressed: terminado ? null : registrarConsumo,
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
          isError: resultado.contains('Ingrese'),
          icon: resultado.isNotEmpty ? Icons.check_circle : null,
        ),
      ],
    );
  }
}
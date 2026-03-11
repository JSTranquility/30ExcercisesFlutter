import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio27 extends StatefulWidget {
  const Ejercicio27({super.key});

  @override
  State<Ejercicio27> createState() => _Ejercicio27State();
}

class _Ejercicio27State extends State<Ejercicio27> {

  final TextEditingController egresoController = TextEditingController();

  double cajaInicial = 371;
  double totalEgresos = 0;

  int contador = 1;

  bool terminado = false;

  String resultado = '';

  void registrarEgreso() {

    double? egreso = double.tryParse(egresoController.text);

    if (egreso == null) {
      setState(() {
        resultado = 'Ingrese un valor válido';
      });
      return;
    }

    if (egreso == -1) {

      double restante = cajaInicial - totalEgresos;

      setState(() {
        terminado = true;
        resultado =
            'Total de egresos: ${totalEgresos.toStringAsFixed(2)}\n'
            'Dinero restante en caja: ${restante.toStringAsFixed(2)}';
      });

      return;
    }

    totalEgresos += egreso;

    setState(() {
      contador++;
      resultado =
          'Egreso registrado: ${egreso.toStringAsFixed(2)}\n'
          'Total acumulado: ${totalEgresos.toStringAsFixed(2)}';
    });

    egresoController.clear();

  }

  void reiniciar() {

    setState(() {
      totalEgresos = 0;
      contador = 1;
      terminado = false;
      resultado = '';
    });

    egresoController.clear();
  }

  @override
  void dispose() {
    egresoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return ExercisePageScaffold(
      title: 'Ejercicio 27',
      subtitle: 'Control de caja',
      children: [
        Text(
          terminado
              ? 'FIN DEL PROCESO'
              : 'Ingreso de egreso N $contador',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 24),
        CustomTextField(
          controller: egresoController,
          label: 'Egreso',
          hint: 'Ej: 50 (o -1 para terminar)',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.attach_money,
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          label: 'Registrar Egreso',
          icon: Icons.add,
          onPressed: terminado ? null : registrarEgreso,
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
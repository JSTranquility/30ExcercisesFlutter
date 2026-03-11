import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio7 extends StatefulWidget {
  const Ejercicio7({super.key});

  @override
  State<Ejercicio7> createState() => _Ejercicio7State();
}

class _Ejercicio7State extends State<Ejercicio7> {

  final TextEditingController trabajadoresController = TextEditingController();
  final TextEditingController horasController = TextEditingController();
  final TextEditingController tarifaController = TextEditingController();

  String resultado = '';
  double suma = 0;
  int trabajadorActual = 1;
  int totalTrabajadores = 0;

  void iniciarProceso() {

    int? numero = int.tryParse(trabajadoresController.text);

    if (numero == null || numero <= 0) {
      setState(() {
        resultado = 'Ingrese una cantidad válida de trabajadores';
      });
      return;
    }

    setState(() {
      totalTrabajadores = numero;
      trabajadorActual = 1;
      suma = 0;
      resultado = 'Ingrese los datos del trabajador 1';
    });

  }

  void calcularSalario() {

    double? horas = double.tryParse(horasController.text);
    double? tarifa = double.tryParse(tarifaController.text);

    if (horas == null || tarifa == null) {
      setState(() {
        resultado = 'Ingrese valores válidos';
      });
      return;
    }

    double salario = horas * tarifa;

    suma += salario;

    if (trabajadorActual < totalTrabajadores) {

      trabajadorActual++;

      horasController.clear();
      tarifaController.clear();

      setState(() {
        resultado = 'Ingrese los datos del trabajador $trabajadorActual';
      });

    } else {

      setState(() {
        resultado = 'La suma total de los salarios es: ${suma.toStringAsFixed(2)}';
      });

    }

  }

  @override
  void dispose() {
    trabajadoresController.dispose();
    horasController.dispose();
    tarifaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExercisePageScaffold(
      title: 'Ejercicio 7',
      subtitle: 'Suma de salarios de trabajadores',
      children: [
        CustomTextField(
          controller: trabajadoresController,
          label: 'Cantidad de trabajadores',
          hint: 'Ej: 5',
          keyboardType: TextInputType.number,
          icon: Icons.people,
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: 'Iniciar',
          icon: Icons.play_arrow,
          onPressed: iniciarProceso,
        ),
        const SizedBox(height: 24),
        CustomTextField(
          controller: horasController,
          label: 'Horas trabajadas',
          hint: 'Ej: 40',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.schedule,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: tarifaController,
          label: 'Tarifa por hora',
          hint: 'Ej: 15.50',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.attach_money,
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          label: 'Calcular Salario',
          icon: Icons.calculate,
          onPressed: calcularSalario,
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
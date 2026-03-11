import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio9 extends StatefulWidget {
  const Ejercicio9({super.key});

  @override
  State<Ejercicio9> createState() => _Ejercicio9State();
}

class _Ejercicio9State extends State<Ejercicio9> {

  final TextEditingController notaController = TextEditingController();

  int aprobadas = 0;
  int desaprobadas = 0;
  int totalNotas = 0;

  double sumaNotas = 0;
  double sumaAprobadas = 0;
  double sumaDesaprobadas = 0;

  String resultado = '';

  void agregarNota() {

    double? nota = double.tryParse(notaController.text);

    if (nota == null || nota < 0 || nota > 20) {
      setState(() {
        resultado = 'Ingrese una nota válida (0 - 20)';
      });
      return;
    }

    totalNotas++;
    sumaNotas += nota;

    if (nota <= 10.5) {
      desaprobadas++;
      sumaDesaprobadas += nota;
    } else {
      aprobadas++;
      sumaAprobadas += nota;
    }

    notaController.clear();

    setState(() {
      resultado = 'Nota agregada';
    });

  }

  void calcularResultados() {

    if (totalNotas == 0) {
      setState(() {
        resultado = 'Debe ingresar al menos una nota';
      });
      return;
    }

    double promedioGeneral = sumaNotas / totalNotas;

    double promedioAprobadas =
        aprobadas > 0 ? sumaAprobadas / aprobadas : 0;

    double promedioDesaprobadas =
        desaprobadas > 0 ? sumaDesaprobadas / desaprobadas : 0;

    setState(() {

      resultado =
          'Notas desaprobadas: $desaprobadas\n'
          'Notas aprobadas: $aprobadas\n'
          'Promedio general: ${promedioGeneral.toStringAsFixed(2)}\n'
          'Promedio aprobadas: ${promedioAprobadas.toStringAsFixed(2)}\n'
          'Promedio desaprobadas: ${promedioDesaprobadas.toStringAsFixed(2)}';

    });

  }

  @override
  void dispose() {
    notaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExercisePageScaffold(
      title: 'Ejercicio 9',
      subtitle: 'Análisis de notas de estudiantes',
      children: [
        CustomTextField(
          controller: notaController,
          label: 'Nota (0 - 20)',
          hint: 'Ej: 15',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.grade,
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: 'Agregar Nota',
          icon: Icons.add,
          onPressed: agregarNota,
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: 'Calcular Resultados',
          icon: Icons.calculate,
          onPressed: calcularResultados,
        ),
        const SizedBox(height: 24),
        ResultCard(
          result: resultado,
          isError: resultado.contains('Debe') || resultado.contains('Ingrese'),
          icon: resultado.isNotEmpty ? Icons.check_circle : null,
        ),
      ],
    );
  }
}

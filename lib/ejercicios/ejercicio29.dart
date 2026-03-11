import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio29 extends StatefulWidget {
  const Ejercicio29({super.key});

  @override
  State<Ejercicio29> createState() => _Ejercicio29State();
}

class _Ejercicio29State extends State<Ejercicio29> {

  final TextEditingController deporteController = TextEditingController();

  int contador = 1;

  int futbol = 0;
  int voley = 0;
  int basquet = 0;
  int ajedrez = 0;

  String resultado = '';

  void registrar() {

    String deporte = deporteController.text.toLowerCase();

    if (deporte == 'futbol') futbol++;
    else if (deporte == 'voley') voley++;
    else if (deporte == 'basquet') basquet++;
    else if (deporte == 'ajedrez') ajedrez++;
    else {
      setState(() {
        resultado = 'Deporte no válido';
      });
      return;
    }

    contador++;

    if (contador > 400) {

      setState(() {
        resultado =
            'Cantidad de futbol: $futbol\n'
            'Cantidad de voley: $voley\n'
            'Cantidad de basquet: $basquet\n'
            'Cantidad de ajedrez: $ajedrez';
      });

    }

    deporteController.clear();
  }

  @override
  void dispose() {
    deporteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    bool terminado = contador > 400;

    return ExercisePageScaffold(
      title: 'Ejercicio 29',
      subtitle: 'Registro de deportes de 400 alumnos',
      children: [
        Text(
          terminado
              ? 'Registro finalizado'
              : 'Alumno N $contador',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 24),
        CustomTextField(
          controller: deporteController,
          label: 'Deporte',
          hint: 'futbol, voley, basquet, ajedrez',
          keyboardType: TextInputType.text,
          icon: Icons.sports_soccer,
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          label: 'Registrar',
          icon: Icons.add,
          onPressed: terminado ? null : registrar,
        ),
        const SizedBox(height: 24),
        ResultCard(
          result: resultado,
          isError: resultado.contains('Deporte no'),
          icon: resultado.isNotEmpty ? Icons.check_circle : null,
        ),
      ],
    );
  }
}
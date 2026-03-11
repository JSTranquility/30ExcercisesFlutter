import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio30 extends StatefulWidget {
  const Ejercicio30({super.key});

  @override
  State<Ejercicio30> createState() => _Ejercicio30State();
}

class _Ejercicio30State extends State<Ejercicio30> {

  final TextEditingController clave1 = TextEditingController();
  final TextEditingController clave2 = TextEditingController();
  final TextEditingController clave3 = TextEditingController();
  final TextEditingController clave4 = TextEditingController();
  final TextEditingController clave5 = TextEditingController();
  final TextEditingController clave6 = TextEditingController();

  String resultado = '';

  void verificar() {

    if (clave1.text == 'tienes' &&
        clave2.text == 'que' &&
        clave3.text == 'ser' &&
        clave4.text == 'invitado' &&
        clave5.text == 'para' &&
        clave6.text == 'ingresar') {

      setState(() {
        resultado = 'BIENVENIDO A LA FIESTA';
      });

    } else {

      setState(() {
        resultado = 'TE EQUIVOCASTE DE FIESTA';
      });

    }

  }

  @override
  Widget build(BuildContext context) {

    return ExercisePageScaffold(
      title: 'Ejercicio 30',
      subtitle: 'Ingrese las claves de la fiesta',
      children: [
        CustomTextField(
          controller: clave1,
          label: 'Clave 1',
          hint: 'Palabra 1',
          keyboardType: TextInputType.text,
          icon: Icons.vpn_key,
        ),
        const SizedBox(height: 12),
        CustomTextField(
          controller: clave2,
          label: 'Clave 2',
          hint: 'Palabra 2',
          keyboardType: TextInputType.text,
          icon: Icons.vpn_key,
        ),
        const SizedBox(height: 12),
        CustomTextField(
          controller: clave3,
          label: 'Clave 3',
          hint: 'Palabra 3',
          keyboardType: TextInputType.text,
          icon: Icons.vpn_key,
        ),
        const SizedBox(height: 12),
        CustomTextField(
          controller: clave4,
          label: 'Clave 4',
          hint: 'Palabra 4',
          keyboardType: TextInputType.text,
          icon: Icons.vpn_key,
        ),
        const SizedBox(height: 12),
        CustomTextField(
          controller: clave5,
          label: 'Clave 5',
          hint: 'Palabra 5',
          keyboardType: TextInputType.text,
          icon: Icons.vpn_key,
        ),
        const SizedBox(height: 12),
        CustomTextField(
          controller: clave6,
          label: 'Clave 6',
          hint: 'Palabra 6',
          keyboardType: TextInputType.text,
          icon: Icons.vpn_key,
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          label: 'Verificar Claves',
          icon: Icons.check,
          onPressed: verificar,
        ),
        const SizedBox(height: 24),
        ResultCard(
          result: resultado,
          isError: resultado.contains('EQUIVOCASTE'),
          icon: resultado.isNotEmpty ? Icons.check_circle : null,
        ),
      ],
    );
  }
}
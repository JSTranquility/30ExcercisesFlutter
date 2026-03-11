import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'ejercicios/ejercicio1.dart';
import 'ejercicios/ejercicio2.dart';
import 'ejercicios/ejercicio3.dart';
import 'ejercicios/ejercicio4.dart';
import 'ejercicios/ejercicio5.dart';
import 'ejercicios/ejercicio6.dart';
import 'ejercicios/ejercicio7.dart';
import 'ejercicios/ejercicio8.dart';
import 'ejercicios/ejercicio9.dart';
import 'ejercicios/ejercicio10.dart';
import 'ejercicios/ejercicio11.dart';
import 'ejercicios/ejercicio12.dart';
import 'ejercicios/ejercicio13.dart';
import 'ejercicios/ejercicio14.dart';
import 'ejercicios/ejercicio15.dart';
import 'ejercicios/ejercicio16.dart';
import 'ejercicios/ejercicio17.dart';
import 'ejercicios/ejercicio18.dart';
import 'ejercicios/ejercicio19.dart';
import 'ejercicios/ejercicio20.dart';
import 'ejercicios/ejercicio21.dart';
import 'ejercicios/ejercicio22.dart';
import 'ejercicios/ejercicio23.dart';
import 'ejercicios/ejercicio24.dart';
import 'ejercicios/ejercicio25.dart';
import 'ejercicios/ejercicio26.dart';
import 'ejercicios/ejercicio27.dart';
import 'ejercicios/ejercicio28.dart';
import 'ejercicios/ejercicio29.dart';
import 'ejercicios/ejercicio30.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '30 Ejercicios',
      theme: AppTheme.lightTheme,
      home: const MenuEjercicios(),
    );
  }
}

class MenuEjercicios extends StatelessWidget {
  const MenuEjercicios({super.key});

  static const ejercicios = [
    Ejercicio1(),
    Ejercicio2(),
    Ejercicio3(),
    Ejercicio4(),
    Ejercicio5(),
    Ejercicio6(),
    Ejercicio7(),
    Ejercicio8(),
    Ejercicio9(),
    Ejercicio10(),
    Ejercicio11(),
    Ejercicio12(),
    Ejercicio13(),
    Ejercicio14(),
    Ejercicio15(),
    Ejercicio16(),
    Ejercicio17(),
    Ejercicio18(),
    Ejercicio19(),
    Ejercicio20(),
    Ejercicio21(),
    Ejercicio22(),
    Ejercicio23(),
    Ejercicio24(),
    Ejercicio25(),
    Ejercicio26(),
    Ejercicio27(),
    Ejercicio28(),
    Ejercicio29(),
    Ejercicio30(),
  ];

  static const List<(String, IconData)> ejerciciosInfo = [
    ('Salario', Icons.attach_money),
    ('Descuento', Icons.local_offer),
    ('Par o Impar', Icons.calculate),
    ('Mayor de Edad', Icons.person),
    ('Conversión Tiempo', Icons.schedule),
    ('Promedio', Icons.trending_up),
    ('Categoría', Icons.category),
    ('Volumen', Icons.view_in_ar),
    ('Descuento Inverso', Icons.discount),
    ('Cálculo', Icons.functions),
    ('Ecuación Cuadrática', Icons.edit),
    ('Área Triángulo', Icons.change_history),
    ('Factorial', Icons.exposure_plus_1),
    ('Suma de Cifras', Icons.add_circle),
    ('Número Primo', Icons.star),
    ('Potencia', Icons.zoom_in),
    ('Raíz Cuadrada', Icons.nature),
    ('Máximo Divisor', Icons.info),
    ('Mínimo Común', Icons.info_outline),
    ('Números Pares', Icons.grid_on),
    ('Suma Iterativa', Icons.view_list),
    ('Contar Dígitos', Icons.numbers),
    ('Invertir Número', Icons.unfold_more),
    ('Número Capicúa', Icons.done_all),
    ('Generar Rango', Icons.dashboard),
    ('Comparación', Icons.compare_arrows),
    ('Validación', Icons.check_circle),
    ('Cálculo Final', Icons.done),
    ('Ejercicio 29', Icons.apps),
    ('Último Ejercicio', Icons.flag),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          children: [
            Text('30 Ejercicios'),
            SizedBox(height: 4),
            Text(
              'Desafíos Matemáticos',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
            ),
          ],
        ),
        elevation: 0,
      ),
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.9,
            ),
            itemCount: 30,
            itemBuilder: (context, index) {
              final numero = index + 1;
              final (titulo, icon) = ejerciciosInfo[index];

              return _EjercicioCard(
                numero: numero,
                titulo: titulo,
                icon: icon,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ejercicios[index],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

class _EjercicioCard extends StatelessWidget {
  final int numero;
  final String titulo;
  final IconData icon;
  final VoidCallback onTap;

  const _EjercicioCard({
    required this.numero,
    required this.titulo,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppTheme.primaryColor.withOpacity(0.1),
                AppTheme.primaryColor.withOpacity(0.05),
              ],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Número del ejercicio
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryColor.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    '$numero',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              // Ícono
              Icon(
                icon,
                size: 32,
                color: AppTheme.primaryColor,
              ),
              const SizedBox(height: 12),
              // Título
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  titulo,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleSmall!.copyWith(
                    color: AppTheme.textColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

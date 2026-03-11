import 'package:flutter/material.dart';
import '../widgets/index.dart';

class Ejercicio11 extends StatefulWidget {
  const Ejercicio11({super.key});

  @override
  State<Ejercicio11> createState() => _Ejercicio11State();
}

class _Ejercicio11State extends State<Ejercicio11> {

  final TextEditingController precioController = TextEditingController();
  final TextEditingController cantidadController = TextEditingController();

  String resultado = '';

  void calcularFactura() {

    double? precio = double.tryParse(precioController.text);
    double? cantidad = double.tryParse(cantidadController.text);

    if (precio == null || cantidad == null) {
      setState(() {
        resultado = 'Ingrese valores válidos';
      });
      return;
    }

    double precioVenta = precio * cantidad;

    double iva = precioVenta * 0.15;

    double precioBruto = precioVenta + iva;

    double descuento = 0;

    if (precioBruto >= 50) {
      descuento = precioBruto * 0.05;
    }

    double total = precioBruto - descuento;

    setState(() {

      resultado =
          'Precio de venta: ${precioVenta.toStringAsFixed(2)}\n'
          'IVA (15%): ${iva.toStringAsFixed(2)}\n'
          'Precio bruto: ${precioBruto.toStringAsFixed(2)}\n'
          'Descuento: ${descuento.toStringAsFixed(2)}\n'
          'Total a pagar: ${total.toStringAsFixed(2)}';

    });

  }

  @override
  void dispose() {
    precioController.dispose();
    cantidadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExercisePageScaffold(
      title: 'Ejercicio 11',
      subtitle: 'Calcular factura de compra',
      children: [
        CustomTextField(
          controller: precioController,
          label: 'Precio del artículo',
          hint: 'Ej: 100.00',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.attach_money,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: cantidadController,
          label: 'Cantidad de artículos',
          hint: 'Ej: 5',
          keyboardType: TextInputType.number,
          icon: Icons.shopping_cart,
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          label: 'Calcular Factura',
          icon: Icons.calculate,
          onPressed: calcularFactura,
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
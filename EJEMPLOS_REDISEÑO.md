# 📚 Ejemplos de Ejercicios Rediseñados

## Comparación: Antes vs Después

### **EJERCICIO 1: Cálculo de Salario**

#### ❌ ANTES (Básico)
```dart
@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text('Ejercicio 1'),
      centerTitle: true,
    ),
    body: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: horasController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Horas trabajadas',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 15),
          TextField(
            controller: tarifaController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Tarifa por hora',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: calcularSalario,
              child: const Text('Calcular salario'),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            resultado,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          )
        ],
      ),
    ),
  );
}
```

#### ✅ DESPUÉS (Moderno)
```dart
@override
Widget build(BuildContext context) {
  return ExercisePageScaffold(
    title: 'Ejercicio 1',
    subtitle: 'Cálculo de salario con horas extras',
    children: [
      CustomTextField(
        controller: horasController,
        label: 'Horas trabajadas',
        hint: 'Ej: 45',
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
        isError: resultado.contains('Error') || resultado.contains('Por favor'),
        icon: resultado.isNotEmpty ? Icons.check_circle : null,
      ),
    ],
  );
}
```

**Diferencias visuales:**
- ❌ Border de input básico → ✅ Bordes redondeados (12px)
- ❌ AppBar simple → ✅ AppBar con subtitle descriptivo
- ❌ Texto de resultado simple → ✅ Tarjeta destacada con ícono
- ❌ Sin ícones de ayuda → ✅ Ícones relevantes en cada campo
- ❌ Botón de 50px → ✅ Botón de 54px con mejor estilo
- ❌ Padding inconsistente → ✅ Espaciado uniforme

---

### **EJERCICIO 2: Cálculo de Descuentos**

#### ✅ REDISEÑADO
```dart
@override
Widget build(BuildContext context) {
  return ExercisePageScaffold(
    title: 'Ejercicio 2',
    subtitle: 'Cálculo de descuentos escalonados',
    children: [
      CustomTextField(
        controller: sueldoController,
        label: 'Sueldo',
        hint: 'Ej: 1500.00',
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        icon: Icons.attach_money,
      ),
      const SizedBox(height: 24),
      PrimaryButton(
        label: 'Calcular Descuento',
        icon: Icons.calculate,
        onPressed: calcularDescuento,
      ),
      const SizedBox(height: 24),
      ResultCard(
        result: resultado,
        isError: resultado.contains('Error') || resultado.contains('Por favor'),
        icon: resultado.isNotEmpty ? Icons.check_circle : null,
      ),
    ],
  );
}

// Lógica matemática INTACTA
void calcularDescuento() {
  double? sueldo = double.tryParse(sueldoController.text);
  
  if (sueldo == null) {
    setState(() {
      resultado = 'Por favor, ingresa un sueldo válido.';
    });
    return;
  }
  
  // ... resto de la lógica exactamente igual
}
```

---

### **EJERCICIO 5: Conversión de Tiempo**

#### ✅ REDISEÑADO
```dart
@override
Widget build(BuildContext context) {
  return ExercisePageScaffold(
    title: 'Ejercicio 5',
    subtitle: 'Convertir minutos a días, horas y minutos',
    children: [
      CustomTextField(
        controller: minutosController,
        label: 'Tiempo en minutos',
        hint: 'Ej: 1500',
        keyboardType: TextInputType.number,
        icon: Icons.schedule,
      ),
      const SizedBox(height: 24),
      PrimaryButton(
        label: 'Calcular',
        icon: Icons.calculate,
        onPressed: calcularTiempo,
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
```

---

### **EJERCICIO 10: Suma de Dígitos**

#### ✅ REDISEÑADO
```dart
@override
Widget build(BuildContext context) {
  return ExercisePageScaffold(
    title: 'Ejercicio 10',
    subtitle: 'Suma de dígitos de un número',
    children: [
      CustomTextField(
        controller: numeroController,
        label: 'Número',
        hint: 'Ej: 12345',
        keyboardType: TextInputType.number,
        icon: Icons.numbers,
      ),
      const SizedBox(height: 24),
      PrimaryButton(
        label: 'Calcular Suma',
        icon: Icons.calculate,
        onPressed: calcularSumaDigitos,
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

// La lógica compleja permanece EXACTAMENTE igual
void calcularSumaDigitos() {
  int? numero = int.tryParse(numeroController.text);
  
  if (numero == null) {
    setState(() {
      resultado = 'Ingrese un número válido';
    });
    return;
  }
  
  int suma = 0;
  int residuo;
  int num = numero.abs();
  
  while (num != 0) {
    residuo = num % 10;
    suma = suma + residuo;
    num = num ~/ 10;
  }
  
  setState(() {
    resultado = 'La suma de los dígitos es: $suma';
  });
}
```

---

## 🎨 Estructura Visuales

### **Menú Principal - Grid de 2 columnas**
```
┌─────────────────────────────────────┐
│  30 Ejercicios                      │
│  Desafíos Matemáticos               │
└─────────────────────────────────────┘
        │              │
      ┌─▼──┐        ┌─▼──┐
      │ 1  │        │ 2  │
      │💰  │        │🏷️  │
      │Sal │        │Desc│
      └────┘        └────┘
        │              │
      ┌─▼──┐        ┌─▼──┐
      │ 3  │        │ 4  │
      │🧮  │        │👤  │
      │P/I │        │Edad│
      └────┘        └────┘
```

### **Pantalla de Ejercicio - Estructura**
```
┌──────────────────────────────────┐
│  Ejercicio 1                     │
├──────────────────────────────────┤
│  Cálculo de salario con horas extras
│  (gris claro)                    │
├──────────────────────────────────┤
│  ┌────────────────────────────┐  │
│  │ ⏰ Horas trabajadas        │  │
│  │ [Ej: 45                 ]  │  │
│  └────────────────────────────┘  │
│                                  │
│  ┌────────────────────────────┐  │
│  │ 💵 Tarifa por hora         │  │
│  │ [Ej: 15.50              ]  │  │
│  └────────────────────────────┘  │
│                                  │
│  ┌────────────────────────────┐  │
│  │  🧮 CALCULAR SALARIO       │  │
│  └────────────────────────────┘  │
│                                  │
│  ┌────────────────────────────┐  │
│  │ ✓ El salario es: $670.00  │  │
│  └────────────────────────────┘  │
└──────────────────────────────────┘
```

---

## 📱 Características de los Widgets

### **CustomTextField**
```
┌──────────────────────────────────┐
│ 💰 Horas trabajadas              │  ← Ícono + Label
│ ┌────────────────────────────┐   │
│ │ Ej: 45                  │   │  ← Hint text
│ └────────────────────────────┘   │
└──────────────────────────────────┘
```

**Cuando está vacío:** Border gris suave
**Cuando está enfocado:** Border indigo (2px)
**Con error:** Border rojo

### **PrimaryButton**
```
┌────────────────────────────────┐
│  🧮  CALCULAR SALARIO          │  ← Ícono + Label
└────────────────────────────────┘
     Sombra suave bajo el botón
```

**Hover:** Sombra más pronunciada
**Disabled:** Opacidad reducida (50%)
**Loading:** Spinner circular

### **ResultCard**
```
┌────────────────────────────────┐
│ ✓ El salario es: $670.00       │  ← Ícono verde (éxito)
│ Monto neto: $620.00            │
└────────────────────────────────┘

O si hay error:
┌────────────────────────────────┐
│ ✗ Error: Valor inválido        │  ← Ícono rojo
└────────────────────────────────┘
```

---

## 🔍 Características Detalladas

### **ExercisePageScaffold**
- ✅ AppBar indigo con título blanco
- ✅ Subtitle opcional en gris (subtexto)
- ✅ Card principal con padding
- ✅ Fondo gris claro
- ✅ SingleChildScrollView automático
- ✅ Bordes redondeados (16px)

### **CustomTextField**
- ✅ Border radius: 12px
- ✅ Label + Hint
- ✅ Ícono a la izquierda (opcional)
- ✅ Focus state con color indigo
- ✅ Padding consistente
- ✅ Soporte para decimal numbers

### **PrimaryButton**
- ✅ Altura: 54px
- ✅ Ancho: 100% por defecto
- ✅ Border radius: 12px
- ✅ Sombra: 4px
- ✅ Loading spinner integrado
- ✅ Disabled state (onPressed = null)

### **ResultCard**
- ✅ Card con elevation: 4
- ✅ Border subtil colored
- ✅ Ícono representativo (opcional)
- ✅ Alto padding interno
- ✅ Placeholder cuando vacío
- ✅ Soporte para multi-line text

---

## 🎯 Patrones de Uso

### **Patrón estándar en todos los ejercicios:**

1. **Imports**
   ```dart
   import 'package:flutter/material.dart';
   import '../widgets/index.dart';
   ```

2. **Estado**
   ```dart
   final TextEditingController controller = TextEditingController();
   String resultado = '';
   
   @override
   void dispose() {
     controller.dispose();
     super.dispose();
   }
   ```

3. **Función de cálculo** (INTACTA)
   ```dart
   void calcular() {
     // Tu lógica aquí - SIN CAMBIOS
     setState(() {
       resultado = 'tu resultado';
     });
   }
   ```

4. **Build method**
   ```dart
   return ExercisePageScaffold(
     title: 'Ejercicio N',
     subtitle: 'Descripción',
     children: [
       CustomTextField(...),
       const SizedBox(height: 16),
       // más widgets
       PrimaryButton(...),
       const SizedBox(height: 24),
       ResultCard(...),
     ],
   );
   ```

---

## 💡 Notas Importantes

✅ **La lógica está 100% preservada** - Solo el UI cambió
✅ **Todos los ejercicios siguen el mismo patrón** - Consistencia perfecta
✅ **Fácil de mantener** - Cambios en theme se aplican a toda la app
✅ **Reutilizable** - Los widgets pueden usarse en nuevas pantallas
✅ **Responsive** - Se adapta a diferentes pantallas

---

**¡Tu app ahora luce como una app profesional, moderna y completada!** 🎉

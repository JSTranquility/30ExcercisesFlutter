# 📚 Guía de Mantenimiento y Próximas Mejoras

## 🔧 Cómo Mantener el Código

### **Estructura del Proyecto**
```
lib/
├── main.dart                      ← Menú principal
├── theme/
│   └── app_theme.dart            ← Colores, tipografía, estilos
├── widgets/                       ← Componentes reutilizables
│   ├── custom_text_field.dart
│   ├── result_card.dart
│   ├── primary_button.dart
│   ├── exercise_page_scaffold.dart
│   └── index.dart
└── ejercicios/                    ← Lógica de ejercicios
    ├── ejercicio1.dart → ejercicio30.dart
```

---

## 🎨 Cómo Cambiar el Diseño Global

### **1. Cambiar la Paleta de Colores**

Edita `lib/theme/app_theme.dart`:

```dart
// Antes
static const Color primaryColor = Color(0xFF6366F1);  // Indigo
static const Color accentColor = Color(0xFF06B6D4);   // Cyan

// Después
static const Color primaryColor = Color(0xFF8B5CF6);  // Purple
static const Color accentColor = Color(0xFFF43F5E);   // Rose
```

**Cambios se aplican automáticamente a:**
- AppBar
- Buttons
- TextField borders
- Icons
- Gradients

### **2. Cambiar Tamaños de Bordes**

```dart
// En custom_text_field.dart
BorderRadius.circular(12)  // Cambiar a 8, 16, 20, etc

// En primary_button.dart
BorderRadius.circular(12)  // Cambiar a otro valor

// AppBar en exercise_page_scaffold.dart
BorderRadius.circular(16)  // Campo de resultado
```

### **3. Cambiar Espaciado**

```dart
// En ejercicios
const SizedBox(height: 16)  // INPUT SPACING
const SizedBox(height: 24)  // BUTTON SPACING
const SizedBox(height: 24)  // RESULT SPACING

// Cambiar valores globales aquí
// Búsqueda rápida: Ctrl+H "SizedBox(height: 24)" → "SizedBox(height: 20)"
```

### **4. Cambiar Tipografía**

En `app_theme.dart`, edita `textTheme`:

```dart
bodyLarge: TextStyle(
  fontSize: 16,           // Cambiar a 14, 18, etc
  fontWeight: FontWeight.w400,
  color: textColor,
),
```

---

## ➕ Cómo Agregar Nuevos Componentes

### **Ejemplo: Crear un Switch Reutilizable**

1. Crea `lib/widgets/custom_switch.dart`:

```dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CustomSwitch extends StatelessWidget {
  final String label;
  final bool value;
  final Function(bool) onChanged;

  const CustomSwitch({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: AppTheme.primaryColor,
        ),
      ],
    );
  }
}
```

2. Agrégalo al `lib/widgets/index.dart`:

```dart
export 'custom_switch.dart';
```

3. Úsalo en un ejercicio:

```dart
import '../widgets/index.dart';

// En el build method
CustomSwitch(
  label: 'Habilitar descuento',
  value: descuentoEnabled,
  onChanged: (value) {
    setState(() {
      descuentoEnabled = value;
    });
  },
),
```

---

## 🎯 Cómo Extender los Widgets Existentes

### **Hacer CustomTextField con validación**

```dart
// En custom_text_field.dart, agregar:
final String? Function(String?)? validator;

// En el constructor
const CustomTextField({
  //... otros parámetros
  this.validator,
});

// En el build, usar Form:
Form(
  autovalidateMode: AutovalidateMode.onUserInteraction,
  child: TextFormField(
    validator: validator,
    // ... resto del código
  ),
)
```

### **Agregar más opciones al PrimaryButton**

```dart
// Agregar en constructor:
final Color? backgroundColor;
final double? borderRadius;
final double height;

// Usar en el style:
backgroundColor: backgroundColor ?? AppTheme.primaryColor,
shape: RoundedRectangleBorder(
  borderRadius: BorderRadius.circular(borderRadius ?? 12),
),
```

---

## 📱 Cómo Agregar una Nueva Pantalla

### **Ejemplo: Agregar pantalla de "Acerca de"**

1. Crea `lib/screens/about_screen.dart`:

```dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Acerca de'),
      ),
      backgroundColor: AppTheme.backgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '30 Ejercicios',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            Text(
              'Versión 1.0',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
```

2. Agrégalo en `main.dart`:

```dart
// En el menú principal, en el AppBar
AppBar(
  actions: [
    IconButton(
      icon: const Icon(Icons.info),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AboutScreen()),
        );
      },
    ),
  ],
)
```

---

## 🐛 Troubleshooting Común

### **Problema: Color no cambia en toda la app**
**Solución:** Asegúrate de usar `AppTheme.primaryColor` en lugar de hardcodear colores.

### **Problema: Widget se ve diferente en un ejercicio**
**Solución:** Verifica que esté usando ExercisePageScaffold en lugar de Scaffold.

### **Problema: TextField desalineado**
**Solución:** Revisa que CustomTextField tenga ```const SizedBox(height: 16)``` entre campos.

### **Problema: Botón no responde**
**Solución:** 
- Si `onPressed: null`, el botón se disablea automáticamente
- Si es condicional, usa: `onPressed: condicion ? miFunction : null`

---

## 🚀 Ideas para Próximas Mejoras

### **1. Dark Mode**
```dart
// En app_theme.dart, agregar darkTheme
return MaterialApp(
  theme: AppTheme.lightTheme,
  darkTheme: AppTheme.darkTheme,  ← AGREGAR
  themeMode: ThemeMode.system,
);
```

### **2. Animaciones**
- Agregar transiciones suaves entre pantallas
- Animar entrada de ResultCard
- Bounce effect en GridView

### **3. Persistencia de Datos**
- Guardar resultados con shared_preferences
- Historial de cálculos por ejercicio
- Favoritos

### **4. Búsqueda**
- SearchBar en el menú
- Filtrar ejercicios por nombre

### **5. Traducción**
- Agregar soporte para múltiples idiomas
- Usar `intl` package

### **6. Analytics**
- Rastrear qué ejercicios se usan más
- Medir tiempo en cada pantalla

---

## 📋 Checklist para Proyectos Futuros

Cuando hagas cambios globales, verifica:

- [ ] Colors consistentes en `app_theme.dart`
- [ ] BorderRadius consistente (12px → inputs, 16px → cards)
- [ ] Spacing consistente (16px entre inputs, 24px antes de botones)
- [ ] Tipografía consistente (usar Theme.of(context))
- [ ] Todos los ejercicios siguen el patrón
- [ ] No hay imports duplicados
- [ ] Usa `const` donde sea posible
- [ ] Dispose de controladores

---

## 🔄 Mantener Consistencia

### **Template para nuevos ejercicios:**

```dart
import 'package:flutter/material.dart';
import '../widgets/index.dart';

class EjercicioN extends StatefulWidget {
  const EjercicioN({super.key});

  @override
  State<EjercicioN> createState() => _EjercicioNState();
}

class _EjercicioNState extends State<EjercicioN> {
  final TextEditingController controller = TextEditingController();
  String resultado = '';

  void calcular() {
    // Tu lógica aquí
    setState(() {
      resultado = 'resultado';
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExercisePageScaffold(
      title: 'Ejercicio N',
      subtitle: 'Descripción',
      children: [
        CustomTextField(
          controller: controller,
          label: 'Label',
          hint: 'Ej: 42',
          icon: Icons.icon,
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          label: 'Calcular',
          icon: Icons.calculate,
          onPressed: calcular,
        ),
        const SizedBox(height: 24),
        ResultCard(
          result: resultado,
          isError: false,
          icon: Icons.check_circle,
        ),
      ],
    );
  }
}
```

---

## 📞 Soporte Rápido

**¿Código lento?**
→ Revisa que uses `const` en widgets estáticos

**¿Leak de memoria?**
→ Revisa dispose() de controladores

**¿UI lag en animaciones?**
→ Usa GestureDetector en lugar de InkWell si es necesario

**¿Color sale diferente?**
→ Revisa que sea exactamente en formato Color(0xFFxxxxxx)

---

**¡Tu app está lista para mantener y mejorar!** 🚀

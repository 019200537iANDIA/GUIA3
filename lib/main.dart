// main.dart
// Archivo principal de la app, aquí decides qué actividad ejecutar.
// Puedes cambiar entre TabBar (actividad 1 y 2) o Navigator (actividad 3 y 4).

import 'package:flutter/material.dart';
import 'screens/tabs_screen.dart';
import 'pages/pagina01.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Guía 03 - TabBar y Navegación',
      theme: ThemeData(primarySwatch: Colors.blue),

      // 🔹 Cambia según la actividad:
      // home: const TabsScreen(),   //  Actividades 1 y 2 (TabBar)
      home: const Pagina01(),        //  Actividades 3 y 4 (Navigator)
    );
  }
}

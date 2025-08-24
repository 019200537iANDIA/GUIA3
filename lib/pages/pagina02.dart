// pagina02.dart
// Actividad 3 y 4: segunda página con botón de regreso personalizado.

import 'package:flutter/material.dart';

class Pagina02 extends StatelessWidget {
  const Pagina02({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Página 02")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Bienvenido a la Página 02"),
            const SizedBox(height: 20),
            //  Este botón es para Actividad 4
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // 👉 Regresa a la página anterior
              },
              child: const Text("Regresar a la página anterior"),
            ),
          ],
        ),
      ),
    );
  }
}

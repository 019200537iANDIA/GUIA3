// pagina01.dart
// Actividad 3: primera página con botón para ir a la página 02.

import 'package:flutter/material.dart';
import 'pagina02.dart';

class Pagina01 extends StatelessWidget {
  const Pagina01({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Página 01")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            //  Navegar a Página 02
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const Pagina02()),
            );
          },
          child: const Text("Ir a la Página 02"),
        ),
      ),
    );
  }
}

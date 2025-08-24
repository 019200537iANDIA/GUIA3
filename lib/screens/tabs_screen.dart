// tabs_screen.dart
// Actividades 1 y 2: uso de TabBar en Flutter.

import 'package:flutter/material.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    //  Cambiar length: 4 para Actividad 1, 10 para Actividad 2
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Actividad 1 y 2 - TabBar"),
        bottom: TabBar(
          controller: _tabController,
          // 👇 Para Actividad 1 (4 pestañas fijas)
          tabs: const [
            Tab(text: "Inicio", icon: Icon(Icons.home)),
            Tab(text: "Perfil", icon: Icon(Icons.person)),
            Tab(text: "Ajustes", icon: Icon(Icons.settings)),
            Tab(text: "Ayuda", icon: Icon(Icons.help)),
          ],

          // 👇 Si estás en Actividad 2 (10 pestañas), reemplaza arriba por esto:
          // isScrollable: true,
          // tabs: List.generate(10, (index) => Tab(text: "Tab ${index + 1}")),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        //  Para Actividad 1
        children: const [
          Center(child: Text("Contenido de Inicio")),
          Center(child: Text("Contenido de Perfil")),
          Center(child: Text("Contenido de Ajustes")),
          Center(child: Text("Contenido de Ayuda")),
        ],

        //  Para Actividad 2 (10 pestañas)
        // children: List.generate(
        //   10,
        //   (index) => Center(child: Text("Contenido Tab ${index + 1}")),
        // ),
      ),
    );
  }
}

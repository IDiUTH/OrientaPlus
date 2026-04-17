import 'package:flutter/material.dart';

class CareerDetailScreen extends StatelessWidget {
  const CareerDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Detalle de carrera'),
          bottom: const TabBar(
            tabs: [
              Tab(text: '¿Sabías que...?'),
              Tab(text: 'Reflexiona'),
              Tab(text: '¡Juega!'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            Center(child: Text('Tab de datos curiosos')),
            Center(child: Text('Tab de quiz vocacional')),
            Center(child: Text('Tab de minijuego')),
          ],
        ),
      ),
    );
  }
}
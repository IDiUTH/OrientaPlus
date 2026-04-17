import 'package:flutter/material.dart';

class ReportPetScreen extends StatelessWidget {
  const ReportPetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reportar mascota'),
      ),
      body: const Center(
        child: Text('ReportPetScreen'),
      ),
    );
  }
}
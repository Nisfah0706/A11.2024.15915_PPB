import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tentang')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            children: [
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.person_outline),
                title: const Text('Rohimatun Nisfah'), // Ganti pakai nama asli
                subtitle: const Text('A11.2024.15915'), // NIM kamu
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.devices_outlined),
                title: const Text('Dukungan Layar'),
                subtitle: const Text('Ponsel, Tablet, Desktop'),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.assignment_outlined),
                title: const Text('Tugas'),
                subtitle: const Text('Praktikum P07 - Gate 1'),
              ),
              const Divider(),
            ],
          ),
        ),
      ),
    );
  }
}
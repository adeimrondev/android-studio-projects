import 'package:flutter/material.dart';

class HalamanBeranda extends StatelessWidget {
  const HalamanBeranda({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Beranda')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/profile'), // <-- Ditambah 'e'
              child: const Text('Ke Profil (tanpa data)'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(
                context,
                '/produk',
                arguments: {'id': 7, 'nama': 'Laptop Gaming'},
              ),
              child: const Text('Ke Produk (dengan arguments)'),
            ),
          ],
        ),
      ),
    );
  }
}
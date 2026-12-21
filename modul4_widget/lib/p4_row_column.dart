import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Row dan Column')),
        body: const Padding(
          padding: EdgeInsets.all(16),
          child: ContohLayout(),
        ),
      ),
    );
  }
}

// Widget kecil yang dipakai berulang
class Kotak extends StatelessWidget {
  final Color warna;
  final String label;

  const Kotak({
    super.key,
    required this.warna,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      height: 70,
      color: warna,
      alignment: Alignment.center,
      child: Text(
        label,
        style: const TextStyle(color: Colors.white, fontSize: 20),
      ),
    );
  }
}

class ContohLayout extends StatelessWidget {
  const ContohLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Bagian 1: Row dengan MainAxisAlignment
        const Text('1. Row - mainAxisAlignment: spaceBetween'),
        const SizedBox(height: 8),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Kotak(warna: Colors.red, label: 'A'),
            Kotak(warna: Colors.green, label: 'B'),
            Kotak(warna: Colors.blue, label: 'C'),
          ],
        ),
        const SizedBox(height: 24),

        // Bagian 2: Row dengan Expanded (rasio flex 1 : 2 : 1)
        const Text('2. Row - Expanded (flex 1 : 2 : 1)'),
        const SizedBox(height: 8),
        const Row(
          children: [
            Expanded(
              flex: 1,
              child: ColoredBox(
                color: Colors.red,
                child: SizedBox(height: 50),
              ),
            ),
            Expanded(
              flex: 2,
              child: ColoredBox(
                color: Colors.green,
                child: SizedBox(height: 50),
              ),
            ),
            Expanded(
              flex: 1,
              child: ColoredBox(
                color: Colors.blue,
                child: SizedBox(height: 50),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),

        // Bagian 3: Row berisi Icon dan Column teks profil
        const Text('3. Row berisi Icon dan Column'),
        const SizedBox(height: 8),
        const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.person, size: 48),
            SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Budi Santoso',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text('Mahasiswa Teknik Informatika'),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Praktikum Navigator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const HalamanBeranda(),
    );
  }
}

// -------------------------------------------------------------
// Langkah 3. Halaman Beranda
// -------------------------------------------------------------
class HalamanBeranda extends StatelessWidget {
  const HalamanBeranda({super.key});

  Future<void> _bukaDetail(BuildContext context) async {
    // Kirim data lewat konstruktor, lalu TUNGGU hasil dari halaman tujuan
    final hasil = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => const HalamanDetail(nama: 'Budi Santoso'),
      ),
    );

    // Pastikan widget masih terpasang sebelum memakai context setelah await
    if (!context.mounted) return;

    if (hasil != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Hasil dari halaman detail: $hasil')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Beranda')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _bukaDetail(context),
          child: const Text('Buka Halaman Detail'),
        ),
      ),
    );
  }
}

// -------------------------------------------------------------
// Langkah 4. Halaman Detail (Menerima Data & Mengembalikan Nilai)
// -------------------------------------------------------------
class HalamanDetail extends StatelessWidget {
  final String nama;

  const HalamanDetail({super.key, required this.nama});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Halo, $nama!', style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, 'Disetujui'),
              child: const Text('Setujui dan Kembali'),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => Navigator.pop(context, 'Ditolak'),
              child: const Text('Tolak dan Kembali'),
            ),
          ],
        ),
      ),
    );
  }

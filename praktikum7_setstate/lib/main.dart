import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Praktikum setState',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const HalamanCounter(),
    );
  }
}

class HalamanCounter extends StatefulWidget {
  const HalamanCounter({super.key});

  @override
  State<HalamanCounter> createState() => _HalamanCounterState();
}

class _HalamanCounterState extends State<HalamanCounter> {
  // State milik halaman ini (Lifting State Up)
  int _jumlah = 0;

  void _tambah() {
    setState(() => _jumlah++);
  }

  void _kurang() {
    if (_jumlah == 0) return;
    setState(() => _jumlah--);
  }

  void _reset() {
    setState(() => _jumlah = 0);
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('build: HalamanCounter');
    return Scaffold(
      appBar: AppBar(title: const Text('Counter dengan setState')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TampilanAngka(jumlah: _jumlah),
            const SizedBox(height: 24),
            PanelTombol(
              onTambah: _tambah,
              onKurang: _kurang,
              onReset: _reset,
            ),
          ],
        ),
      ),
    );
  }
}

class TampilanAngka extends StatelessWidget {
  final int jumlah;

  const TampilanAngka({super.key, required this.jumlah});

  @override
  Widget build(BuildContext context) {
    debugPrint('build: TampilanAngka');
    return Text(
      '$jumlah',
      style: const TextStyle(fontSize: 72, fontWeight: FontWeight.bold),
    );
  }
}

class PanelTombol extends StatelessWidget {
  final VoidCallback onTambah;
  final VoidCallback onKurang;
  final VoidCallback onReset;

  const PanelTombol({
    super.key,
    required this.onTambah,
    required this.onKurang,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    debugPrint('build: PanelTombol');
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton.filled(
          onPressed: onKurang,
          icon: const Icon(Icons.remove),
        ),
        const SizedBox(width: 12),
        IconButton.filledTonal(
          onPressed: onReset,
          icon: const Icon(Icons.refresh),
        ),
        const SizedBox(width: 12),
        IconButton.filled(
          onPressed: onTambah,
          icon: const Icon(Icons.add),
        ),
      ],
    );
  }
}
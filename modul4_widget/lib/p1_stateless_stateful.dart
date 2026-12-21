import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

// StatelessWidget: tampilan tetap, hanya bergantung pada data dari luar
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Stateless vs Stateful')),
        body: const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Salam(nama: 'Budi'),
              SizedBox(height: 24),
              Counter(),
            ],
          ),
        ),
      ),
    );
  }
}

// StatelessWidget dengan parameter: dapat dipakai ulang dengan data berbeda
class Salam extends StatelessWidget {
  final String nama;
  const Salam({super.key, required this.nama});

  @override
  Widget build(BuildContext context) {
    return Text('Halo, $nama!', style: const TextStyle(fontSize: 24));
  }
}

// StatefulWidget: terdiri dari widget + State
class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int _jumlah = 0; // state

  void _tambah() {
    setState(() {
      _jumlah++; // tanpa setState, layar tidak diperbarui
    });
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('Counter di-build ulang, jumlah = $_jumlah');
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('Anda menekan tombol sebanyak:'),
        Text('$_jumlah', style: const TextStyle(fontSize: 48)),
        ElevatedButton(onPressed: _tambah, child: const Text('Tambah')),
      ],
    );
  }
}
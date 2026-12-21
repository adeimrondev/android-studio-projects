import 'package:flutter/material.dart';

void main() => runApp(const CounterHolder(child: MyApp()));

// -------------------------------------------------------------
// 1) InheritedWidget: Pembawa Data
// -------------------------------------------------------------
class CounterScope extends InheritedWidget {
  final int jumlah;
  final VoidCallback tambah;

  const CounterScope({
    super.key,
    required this.jumlah,
    required this.tambah,
    required super.child,
  });

  static CounterScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<CounterScope>();
    assert(scope != null, 'CounterScope tidak ditemukan di atas widget ini');
    return scope!;
  }

  // Dependen hanya dibangun ulang jika nilai jumlah berubah
  @override
  bool updateShouldNotify(CounterScope oldWidget) =>
      jumlah != oldWidget.jumlah;
}

// -------------------------------------------------------------
// 2) StatefulWidget: Pemegang State
// -------------------------------------------------------------
class CounterHolder extends StatefulWidget {
  final Widget child;

  const CounterHolder({super.key, required this.child});

  @override
  State<CounterHolder> createState() => _CounterHolderState();
}

class _CounterHolderState extends State<CounterHolder> {
  int _jumlah = 0;

  void _tambah() => setState(() => _jumlah++);

  @override
  Widget build(BuildContext context) {
    return CounterScope(
      jumlah: _jumlah,
      tambah: _tambah,
      child: widget.child,
    );
  }
}

// -------------------------------------------------------------
// 3) Aplikasi Utama & Halaman Antarmuka
// -------------------------------------------------------------
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Praktikum InheritedWidget',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.teal,
        useMaterial3: true,
      ),
      home: const HalamanA(),
    );
  }
}

class HalamanA extends StatelessWidget {
  const HalamanA({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Halaman A')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Nilai counter bersama:'),
            const TampilJumlah(),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HalamanB()),
              ),
              child: const Text('Ke Halaman B'),
            ),
          ],
        ),
      ),
      floatingActionButton: const TombolTambah(),
    );
  }
}

class HalamanB extends StatelessWidget {
  const HalamanB({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Halaman B')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Halaman B membaca data yang sama:'),
            const TampilJumlah(),
          ],
        ),
      ),
      floatingActionButton: const TombolTambah(),
    );
  }
}

// -------------------------------------------------------------
// 4) Komponen Terisolasi (Konsumen InheritedWidget)
// -------------------------------------------------------------
// Widget kecil ini TIDAK menerima parameter apa pun,
// data diambil langsung dari InheritedWidget
class TampilJumlah extends StatelessWidget {
  const TampilJumlah({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('build: TampilJumlah');
    final jumlah = CounterScope.of(context).jumlah;
    return Text(
      '$jumlah',
      style: const TextStyle(fontSize: 64, fontWeight: FontWeight.bold),
    );
  }
}

class TombolTambah extends StatelessWidget {
  const TombolTambah({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: CounterScope.of(context).tambah,
      child: const Icon(Icons.add),
    );
  }
}
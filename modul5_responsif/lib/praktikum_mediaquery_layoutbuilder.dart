import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('MediaQuery dan LayoutBuilder'),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            InfoMediaQuery(),
            SizedBox(height: 16),
            Text('LayoutBuilder pada lebar penuh'),
            SizedBox(height: 6),
            PetaKelas(),
            SizedBox(height: 16),
            Text('LayoutBuilder pada kotak 300 px'),
            SizedBox(height: 6),
            SizedBox(width: 300, child: PetaKelas()),
            SizedBox(height: 16),
            Text('Panel adaptif (Column < 600, Row >= 600)'),
            SizedBox(height: 6),
            PanelAdaptif(),
          ],
        ),
      ),
    );
  }
}

// MediaQuery: informasi layar/jendela dan perangkat
class InfoMediaQuery extends StatelessWidget {
  const InfoMediaQuery({super.key});

  @override
  Widget build(BuildContext context) {
    final ukuran = MediaQuery.sizeOf(context);
    final orientasi = MediaQuery.orientationOf(context);
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final skalaTeks = MediaQuery.textScalerOf(context).scale(1);
    final kecerahan = MediaQuery.platformBrightnessOf(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'MediaQuery',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text('Lebar            : ${ukuran.width.toStringAsFixed(0)}'),
            Text('Tinggi           : ${ukuran.height.toStringAsFixed(0)}'),
            Text('Orientasi        : ${orientasi.name}'),
            Text('Pixel ratio      : ${dpr.toStringAsFixed(2)}'),
            Text('Skala teks       : ${skalaTeks.toStringAsFixed(2)}'),
            Text('Tema perangkat   : ${kecerahan.name}'),
          ],
        ),
      ),
    );
  }
}

// LayoutBuilder: ruang yang diberikan induk
class PetaKelas extends StatelessWidget {
  const PetaKelas({super.key});

  String _kelas(double lebar) {
    if (lebar < 600) return 'Compact (ponsel)';
    if (lebar < 840) return 'Medium (tablet kecil)';
    return 'Expanded (tablet besar/desktop)';
  }

  Color _warna(double lebar) {
    if (lebar < 600) return Colors.orange.shade100;
    if (lebar < 840) return Colors.green.shade100;
    return Colors.blue.shade100;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final lebar = constraints.maxWidth;
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _warna(lebar),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            'maxWidth = ${lebar.toStringAsFixed(0)}\nKelas: ${_kelas(lebar)}',
            style: const TextStyle(color: Colors.black87),
          ),
        );
      },
    );
  }
}

// Tata letak adaptif dengan LayoutBuilder
class PanelAdaptif extends StatelessWidget {
  const PanelAdaptif({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final panel1 = Container(
          height: 120,
          color: Colors.indigo.shade200,
          alignment: Alignment.center,
          child: const Text('Panel 1'),
        );
        final panel2 = Container(
          height: 120,
          color: Colors.teal.shade200,
          alignment: Alignment.center,
          child: const Text('Panel 2'),
        );

        if (constraints.maxWidth < 600) {
          return Column(
            children: [
              panel1,
              const SizedBox(height: 8),
              panel2,
            ],
          );
        }

        return Row(
          children: [
            Expanded(child: panel1),
            const SizedBox(width: 8),
            Expanded(child: panel2),
          ],
        );
      },
    );
  }
}
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const GridPage(),
    );
  }
}

class GridPage extends StatelessWidget {
  const GridPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('GridView'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'count'),
              Tab(text: 'builder'),
              Tab(text: 'extent'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            GridCount(),
            GridBuilder(),
            GridExtent(),
          ],
        ),
      ),
    );
  }
}

// Widget kotak item grid yang dipakai ulang
class KotakGrid extends StatelessWidget {
  final int nomor;
  const KotakGrid({super.key, required this.nomor});

  @override
  Widget build(BuildContext context) {
    final warna = Colors.primaries[nomor % Colors.primaries.length];
    return Container(
      decoration: BoxDecoration(
        color: warna,
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.center,
      child: Text(
        '$nomor',
        style: const TextStyle(color: Colors.white, fontSize: 24),
      ),
    );
  }
}

// 1. GridView.count: jumlah kolom tetap
class GridCount extends StatelessWidget {
  const GridCount({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
      padding: const EdgeInsets.all(8),
      children: List.generate(12, (i) => KotakGrid(nomor: i + 1)),
    );
  }
}

// 2. GridView.builder + FixedCrossAxisCount
class GridBuilder extends StatelessWidget {
  const GridBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 1.2,
      ),
      itemCount: 60,
      itemBuilder: (context, index) => KotakGrid(nomor: index + 1),
    );
  }
}

// 3. GridView.builder + MaxCrossAxisExtent: kolom menyesuaikan lebar layar
class GridExtent extends StatelessWidget {
  const GridExtent({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 150,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: 60,
      itemBuilder: (context, index) => KotakGrid(nomor: index + 1),
    );
  }
}
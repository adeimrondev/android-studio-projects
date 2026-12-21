import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/tugas_provider.dart';
import '../widgets/form_tambah_tugas.dart';
import '../widgets/tugas_tile.dart';
import 'statistik_page.dart';

class DaftarTugasPage extends StatelessWidget {
  const DaftarTugasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Tugas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.bar_chart),
            tooltip: 'Statistik',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const StatistikPage()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            tooltip: 'Hapus yang selesai',
            onPressed: () => context.read<TugasProvider>().hapusSelesai(),
          ),
        ],
      ),
      body: const Column(
        children: [
          _Ringkasan(),
          _SearchBar(),
          _FilterBar(),
          Expanded(child: _DaftarView()),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => tampilkanFormTambah(context),
        icon: const Icon(Icons.add),
        label: const Text('Tugas'),
      ),
    );
  }
}

class _Ringkasan extends StatelessWidget {
  const _Ringkasan();

  @override
  Widget build(BuildContext context) {
    final aktif = context.select<TugasProvider, int>((p) => p.jumlahAktif);
    final selesai = context.select<TugasProvider, int>((p) => p.jumlahSelesai);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Text(
        '$aktif tugas aktif, $selesai selesai',
        style: Theme.of(context).textTheme.titleMedium,
      ),
    );
  }
}

class _SearchBar extends StatefulWidget {
  const _SearchBar();

  @override
  State<_SearchBar> createState() => _SearchBarState();
}

class _SearchBarState extends State<_SearchBar> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final kataKunci = context.select<TugasProvider, String>((p) => p.kataKunci);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: TextField(
        controller: _searchController,
        onChanged: (nilai) => context.read<TugasProvider>().setKataKunci(nilai),
        decoration: InputDecoration(
          hintText: 'Cari tugas...',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: kataKunci.isNotEmpty
              ? IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              _searchController.clear();
              context.read<TugasProvider>().setKataKunci('');
            },
          )
              : null,
          isDense: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar();

  @override
  Widget build(BuildContext context) {
    final filter = context.select<TugasProvider, FilterTugas>((p) => p.filter);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: SegmentedButton<FilterTugas>(
        segments: const [
          ButtonSegment(value: FilterTugas.semua, label: Text('Semua')),
          ButtonSegment(value: FilterTugas.aktif, label: Text('Aktif')),
          ButtonSegment(value: FilterTugas.selesai, label: Text('Selesai')),
        ],
        selected: {filter},
        onSelectionChanged: (pilihan) =>
            context.read<TugasProvider>().setFilter(pilihan.first),
      ),
    );
  }
}

class _DaftarView extends StatelessWidget {
  const _DaftarView();

  @override
  Widget build(BuildContext context) {
    final daftar = context.watch<TugasProvider>().tugasTampil;

    if (daftar.isEmpty) {
      return const Center(child: Text('Tidak ada tugas'));
    }

    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 88),
      itemCount: daftar.length,
      itemBuilder: (context, i) =>
          TugasTile(key: ValueKey(daftar[i].id), tugas: daftar[i]),
    );
  }
}
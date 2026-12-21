import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/tugas_provider.dart';

class StatistikPage extends StatelessWidget {
  const StatistikPage({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<TugasProvider>();
    final persen = (p.persenSelesai * 100).round();

    return Scaffold(
      appBar: AppBar(title: const Text('Statistik Tugas')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 160,
              height: 160,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CircularProgressIndicator(
                    value: p.persenSelesai,
                    strokeWidth: 12,
                  ),
                  Center(
                    child: Text(
                      '$persen%',
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Text('Total tugas: ${p.total}'),
            Text('Aktif: ${p.jumlahAktif}'),
            Text('Selesai: ${p.jumlahSelesai}'),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: p.jumlahAktif == 0
                  ? null
                  : () {
                context.read<TugasProvider>().tandaiSemuaSelesai();
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    const SnackBar(
                      content: Text('Semua tugas ditandai selesai'),
                    ),
                  );
              },
              icon: const Icon(Icons.done_all),
              label: const Text('Tandai Semua Selesai'),
            ),
            const SizedBox(height: 12),
            FilledButton.tonal(
              onPressed: () => Navigator.pop(context),
              child: const Text('Kembali'),
            ),
          ],
        ),
      ),
    );
  }
}
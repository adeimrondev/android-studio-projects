import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/tugas.dart';
import '../providers/tugas_provider.dart';

class TugasTile extends StatelessWidget {
  final Tugas tugas;

  const TugasTile({super.key, required this.tugas});

  String _formatTanggal(DateTime dt) {
    final hari = dt.day.toString().padLeft(2, '0');
    final bulan = dt.month.toString().padLeft(2, '0');
    return '$hari/$bulan/${dt.year}';
  }

  (IconData, Color, String) _infoPrioritas(Prioritas p) {
    return switch (p) {
      Prioritas.tinggi => (Icons.flag, Colors.red, 'Tinggi'),
      Prioritas.sedang => (Icons.flag, Colors.orange, 'Sedang'),
      Prioritas.rendah => (Icons.outlined_flag, Colors.green, 'Rendah'),
    };
  }

  Future<void> _tampilkanDialogUbahJudul(BuildContext context) async {
    final formKey = GlobalKey<FormState>();
    final controller = TextEditingController(text: tugas.judul);

    await showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Ubah Judul Tugas'),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: controller,
            autofocus: true,
            textInputAction: TextInputAction.done,
            decoration: const InputDecoration(
              labelText: 'Judul tugas',
              border: OutlineInputBorder(),
            ),
            validator: (v) {
              if (v == null || v.trim().isEmpty) return 'Judul tugas wajib diisi';
              if (v.trim().length < 3) return 'Judul minimal 3 karakter';
              return null;
            },
            onFieldSubmitted: (_) {
              if (formKey.currentState!.validate()) {
                context.read<TugasProvider>().ubahJudul(tugas.id, controller.text);
                Navigator.pop(dialogContext);
              }
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                context.read<TugasProvider>().ubahJudul(tugas.id, controller.text);
                Navigator.pop(dialogContext);
              }
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<TugasProvider>();
    final (ikonPrioritas, warnaPrioritas, labelPrioritas) =
    _infoPrioritas(tugas.prioritas);
    final terlambat = tugas.lewatTenggat;

    return Dismissible(
      key: ValueKey(tugas.id),
      direction: DismissDirection.endToStart,
      background: Container(
        color: Theme.of(context).colorScheme.error,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: Icon(
          Icons.delete,
          color: Theme.of(context).colorScheme.onError,
        ),
      ),
      onDismissed: (_) {
        final hasil = provider.hapus(tugas.id);
        if (hasil == null) return;
        final (terhapus, indeks) = hasil;

        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text('"${terhapus.judul}" dihapus'),
              action: SnackBarAction(
                label: 'URUNGKAN',
                onPressed: () => provider.sisipkan(indeks, terhapus),
              ),
            ),
          );
      },
      child: ListTile(
        tileColor: terlambat
            ? Theme.of(context).colorScheme.errorContainer.withValues(alpha: 0.35)
            : null,
        onLongPress: () => _tampilkanDialogUbahJudul(context),
        leading: Checkbox(
          value: tugas.selesai,
          onChanged: (_) => provider.toggleSelesai(tugas.id),
        ),
        title: Text(
          tugas.judul,
          style: TextStyle(
            decoration: tugas.selesai ? TextDecoration.lineThrough : null,
            color: tugas.selesai
                ? Theme.of(context).colorScheme.outline
                : terlambat
                ? Theme.of(context).colorScheme.error
                : null,
            fontWeight: terlambat ? FontWeight.w600 : null,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Dibuat ${_formatTanggal(tugas.dibuatPada)}'),
            if (tugas.tenggat != null)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Row(
                  children: [
                    Icon(
                      terlambat ? Icons.warning_amber_rounded : Icons.event,
                      size: 14,
                      color: terlambat
                          ? Theme.of(context).colorScheme.error
                          : Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      terlambat
                          ? 'Terlambat • Tenggat ${_formatTanggal(tugas.tenggat!)}'
                          : 'Tenggat ${_formatTanggal(tugas.tenggat!)}',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: terlambat ? FontWeight.bold : FontWeight.normal,
                        color: terlambat
                            ? Theme.of(context).colorScheme.error
                            : Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        trailing: Tooltip(
          message: 'Prioritas $labelPrioritas',
          child: Icon(ikonPrioritas, color: warnaPrioritas),
        ),
      ),
    );
  }
}
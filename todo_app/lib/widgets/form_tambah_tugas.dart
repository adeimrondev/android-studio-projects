import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/tugas.dart';
import '../providers/tugas_provider.dart';

Future<void> tampilkanFormTambah(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (_) => const _FormTambahTugas(),
  );
}

class _FormTambahTugas extends StatefulWidget {
  const _FormTambahTugas();

  @override
  State<_FormTambahTugas> createState() => _FormTambahTugasState();
}

class _FormTambahTugasState extends State<_FormTambahTugas> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();
  Prioritas _prioritas = Prioritas.sedang;
  DateTime? _tenggat;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _formatTanggal(DateTime dt) {
    final hari = dt.day.toString().padLeft(2, '0');
    final bulan = dt.month.toString().padLeft(2, '0');
    return '$hari/$bulan/${dt.year}';
  }

  Future<void> _pilihTenggat() async {
    final sekarang = DateTime.now();
    final hasil = await showDatePicker(
      context: context,
      initialDate: _tenggat ?? sekarang,
      firstDate: DateTime(sekarang.year - 1),
      lastDate: DateTime(sekarang.year + 5),
    );
    if (hasil != null) {
      setState(() => _tenggat = hasil);
    }
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;
    context.read<TugasProvider>().tambah(
      _controller.text,
      prioritas: _prioritas,
      tenggat: _tenggat,
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final jarakBawah = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 20, 16, 16 + jarakBawah),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Tugas Baru', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            TextFormField(
              controller: _controller,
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
              onFieldSubmitted: (_) => _simpan(),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<Prioritas>(
              value: _prioritas,
              decoration: const InputDecoration(
                labelText: 'Prioritas',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: Prioritas.rendah,
                  child: Row(
                    children: [
                      Icon(Icons.outlined_flag, color: Colors.green, size: 20),
                      SizedBox(width: 8),
                      Text('Rendah'),
                    ],
                  ),
                ),
                DropdownMenuItem(
                  value: Prioritas.sedang,
                  child: Row(
                    children: [
                      Icon(Icons.flag, color: Colors.orange, size: 20),
                      SizedBox(width: 8),
                      Text('Sedang'),
                    ],
                  ),
                ),
                DropdownMenuItem(
                  value: Prioritas.tinggi,
                  child: Row(
                    children: [
                      Icon(Icons.flag, color: Colors.red, size: 20),
                      SizedBox(width: 8),
                      Text('Tinggi'),
                    ],
                  ),
                ),
              ],
              onChanged: (nilai) {
                if (nilai != null) {
                  setState(() => _prioritas = nilai);
                }
              },
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _pilihTenggat,
              icon: const Icon(Icons.calendar_today),
              label: Text(
                _tenggat == null
                    ? 'Tambah Tenggat Waktu (Opsional)'
                    : 'Tenggat: ${_formatTanggal(_tenggat!)}',
              ),
            ),
            if (_tenggat != null)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => setState(() => _tenggat = null),
                  child: const Text('Hapus Tenggat'),
                ),
              ),
            const SizedBox(height: 12),
            FilledButton(onPressed: _simpan, child: const Text('Simpan')),
          ],
        ),
      ),
    );
  }
}
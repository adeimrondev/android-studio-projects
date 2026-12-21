import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/data_pendaftar.dart';

class RingkasanPage extends StatelessWidget {
  final DataPendaftar data;

  const RingkasanPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ringkasan Pendaftaran')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 450),
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Konfirmasi Data Akun',
                        style: Theme.of(context).textTheme.titleLarge,
                        textAlign: TextAlign.center,
                      ),
                      const Divider(height: 28),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.person, color: Colors.indigo),
                        title: const Text('Nama Lengkap'),
                        subtitle: Text(data.nama, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      ),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.email, color: Colors.indigo),
                        title: const Text('Email'),
                        subtitle: Text(data.email, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      ),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.phone_android, color: Colors.indigo),
                        title: const Text('Nomor HP'),
                        subtitle: Text(data.nomorHp, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      ),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.school, color: Colors.indigo),
                        title: const Text('Program Studi'),
                        subtitle: Text(data.prodi, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => context.pop(), // Kembali ke form pendaftaran
                              child: const Text('Ubah'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: FilledButton(
                              // Lanjut ke halaman Selamat Datang dengan membawa nama
                              onPressed: () => context.go('/welcome', extra: data.nama),
                              child: const Text('Konfirmasi'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
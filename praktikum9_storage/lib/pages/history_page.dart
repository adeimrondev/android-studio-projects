import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../models/profile_record.dart';
import '../services/db_service.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  late Future<List<ProfileRecord>> _historyFuture;

  @override
  void initState() {
    super.initState();
    _historyFuture = DbService.getHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Data (SQLite)')),
      body: FutureBuilder<List<ProfileRecord>>(
        future: _historyFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final items = snapshot.data ?? [];
          if (items.isEmpty) {
            return const Center(child: Text('Belum ada riwayat perubahan profil.'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = items[index];
              return Card(
                child: ListTile(
                  leading: const Icon(CupertinoIcons.clock),
                  title: Text(item.name.isEmpty ? '(Tanpa Nama)' : item.name),
                  subtitle: Text(
                    '${item.email} • ${item.phone}\n${item.location} (${item.updatedAt})',
                  ),
                  isThreeLine: true,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
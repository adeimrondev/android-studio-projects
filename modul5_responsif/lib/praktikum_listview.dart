import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Praktikum ListView'),
            bottom: const TabBar(
              tabs: [
                Tab(text: 'Statis'),
                Tab(text: 'Builder'),
                Tab(text: 'Separated'),
              ],
            ),
          ),
          body: const TabBarView(
            children: [
              TabStatis(),
              TabBuilder(),
              TabSeparated(),
            ],
          ),
        ),
      ),
    );
  }
}

// 1. ListView biasa + ListView horizontal
class TabStatis extends StatelessWidget {
  const TabStatis({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 64,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(12),
            children: [
              for (final k in ['Semua', 'Makanan', 'Minuman', 'Snack', 'Dessert'])
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Chip(label: Text(k)),
                ),
            ],
          ),
        ),
        const Divider(height: 1),
        // Tanpa Expanded, ListView vertikal di dalam Column akan error
        Expanded(
          child: ListView(
            children: const [
              ListTile(
                leading: Icon(Icons.person),
                title: Text('Profil'),
                subtitle: Text('Ubah data diri'),
                trailing: Icon(Icons.chevron_right),
              ),
              ListTile(
                leading: Icon(Icons.notifications),
                title: Text('Notifikasi'),
                subtitle: Text('Atur pemberitahuan'),
                trailing: Icon(Icons.chevron_right),
              ),
              ListTile(
                leading: Icon(Icons.lock),
                title: Text('Privasi'),
                subtitle: Text('Kata sandi dan keamanan'),
                trailing: Icon(Icons.chevron_right),
              ),
              ListTile(
                leading: Icon(Icons.help),
                title: Text('Bantuan'),
                trailing: Icon(Icons.chevron_right),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// 2. ListView.builder: item dibuat saat terlihat saja
class TabBuilder extends StatelessWidget {
  const TabBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 1000,
      itemBuilder: (context, index) {
        debugPrint('build item $index');
        return ListTile(
          leading: CircleAvatar(child: Text('${index + 1}')),
          title: Text('Item ke-${index + 1}'),
          subtitle: const Text('Dibuat saat terlihat di layar'),
        );
      },
    );
  }
}

// 3. ListView.separated: ada pemisah antar-item
class TabSeparated extends StatelessWidget {
  const TabSeparated({super.key});

  @override
  Widget build(BuildContext context) {
    final nama = List.generate(15, (i) => 'Mahasiswa ${i + 1}');
    return ListView.separated(
      itemCount: nama.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) => ListTile(
        leading: const Icon(Icons.person_outline),
        title: Text(nama[index]),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Dipilih: ${nama[index]}')),
          );
        },
      ),
    );
  }
}
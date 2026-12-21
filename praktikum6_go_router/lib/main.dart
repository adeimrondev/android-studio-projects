import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

void main() => runApp(const MyApp());

// =============================================================/
// KONFIGURASI ROUTER DENGAN GO_ROUTER
// =============================================================
final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'beranda',
      builder: (context, state) => const BerandaPage(),
    ),
    GoRoute(
      path: '/produk/:id',
      name: 'produk',
      builder: (context, state) {
        // Membaca path parameter (:id)
        final id = state.pathParameters['id']!;
        return ProdukPage(id: id);
      },
    ),
    GoRoute(
      path: '/cari',
      name: 'cari',
      builder: (context, state) {
        // Membaca query parameter (?q=...)
        final kata = state.uri.queryParameters['q'] ?? '(kosong)';
        return CariPage(kataKunci: kata);
      },
    ),
    GoRoute(
      path: '/kontak',
      name: 'kontak',
      builder: (context, state) {
        // Membaca objek data lewat extra
        final nama = state.extra as String? ?? 'Tanpa nama';
        return KontakPage(nama: nama);
      },
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Menggunakan MaterialApp.router untuk go_router
    return MaterialApp.router(
      title: 'Praktikum go_router',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.deepOrange,
        useMaterial3: true,
      ),
      routerConfig: _router,
    );
  }
}

// =============================================================
// HALAMAN BERANDA
// =============================================================
class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Beranda go_router')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Path Parameter via push
            ElevatedButton(
              onPressed: () => context.push('/produk/42'),
              child: const Text('push: /produk/42'),
            ),
            const SizedBox(height: 12),

            // 2. Query Parameter via push
            ElevatedButton(
              onPressed: () => context.push('/cari?q=flutter'),
              child: const Text('push: /cari?q=flutter'),
            ),
            const SizedBox(height: 12),

            // 3. Named Route + Path Parameter
            ElevatedButton(
              onPressed: () => context.pushNamed(
                'produk',
                pathParameters: {'id': '99'},
              ),
              child: const Text('pushNamed: produk id 99'),
            ),
            const SizedBox(height: 12),

            // 4. Objek Data via Extra
            ElevatedButton(
              onPressed: () => context.push('/kontak', extra: 'Siti Aminah'),
              child: const Text('push dengan extra'),
            ),
            const SizedBox(height: 12),

            // 5. context.go (Mengganti Tumpukan / Replace Stack)
            OutlinedButton(
              onPressed: () => context.go('/produk/1'),
              child: const Text('go: /produk/1 (ganti tumpukan)'),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================
// HALAMAN TUJUAN 1: PRODUK (Path Parameter)
// =============================================================
class ProdukPage extends StatelessWidget {
  final String id;
  const ProdukPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Produk $id')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('ID produk: $id', style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go('/'),
              child: const Text('Kembali ke Beranda (go)'),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================
// HALAMAN TUJUAN 2: CARI (Query Parameter)
// =============================================================
class CariPage extends StatelessWidget {
  final String kataKunci;
  const CariPage({super.key, required this.kataKunci});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pencarian')),
      body: Center(
        child: Text(
          'Kata kunci: $kataKunci',
          style: const TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}

// =============================================================
// HALAMAN TUJUAN 3: KONTAK (Extra Object)
// =============================================================
class KontakPage extends StatelessWidget {
  final String nama;
  const KontakPage({super.key, required this.nama});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kontak')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Nama: $nama', style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.pop(),
              child: const Text('Kembali (pop)'),
            ),
          ],
        ),
      ),
    );
  }
}
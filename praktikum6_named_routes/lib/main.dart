import 'package:flutter/material.dart';
import 'halaman_beranda.dart';
import 'halaman_produk.dart';
import 'halaman_profil.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Named Routes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.teal,
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HalamanBeranda(),
        '/profil': (context) => const HalamanProfil(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/produk') {
          final args = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (context) => HalamanProduk(
              id: args['id'] as int,
              nama: args['nama'] as String,
            ),
          );
        }
        return null; // Route tidak dikenal
      },
    );
  }
}
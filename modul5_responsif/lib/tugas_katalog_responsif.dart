import 'package:flutter/material.dart';

void main() => runApp(const KatalogApp());

// =========================================================================
// 1. DATA MODEL CLASS & 12 DATA WISATA
// =========================================================================
class TempatWisata {
  final String nama;
  final String lokasi;
  final String kategori;
  final double rating;
  final String harga;
  final IconData ikon;

  const TempatWisata({
    required this.nama,
    required this.lokasi,
    required this.kategori,
    required this.rating,
    required this.harga,
    required this.ikon,
  });
}

const List<TempatWisata> daftarWisata = [
  TempatWisata(
    nama: 'Curug Putri Palutungan',
    lokasi: 'Kuningan',
    kategori: 'Alam',
    rating: 4.6,
    harga: 'Rp 20.000',
    ikon: Icons.waterfall_chart,
  ),
  TempatWisata(
    nama: 'Waduk Darma',
    lokasi: 'Kuningan',
    kategori: 'Danau',
    rating: 4.7,
    harga: 'Rp 15.000',
    ikon: Icons.waves,
  ),
  TempatWisata(
    nama: 'Gunung Ciremai 3.078 MDPL',
    lokasi: 'Kuningan - Majalengka',
    kategori: 'Gunung',
    rating: 4.9,
    harga: 'Rp 50.000',
    ikon: Icons.terrain,
  ),
  TempatWisata(
    nama: 'Telaga Biru Cicerem',
    lokasi: 'Kuningan',
    kategori: 'Danau',
    rating: 4.8,
    harga: 'Rp 15.000',
    ikon: Icons.pool,
  ),
  TempatWisata(
    nama: 'Sukageuri View',
    lokasi: 'Kuningan',
    kategori: 'Panorama',
    rating: 4.5,
    harga: 'Rp 15.000',
    ikon: Icons.landscape,
  ),
  TempatWisata(
    nama: 'Gedung Sate',
    lokasi: 'Bandung',
    kategori: 'Sejarah',
    rating: 4.7,
    harga: 'Rp 5.000',
    ikon: Icons.account_balance,
  ),
  TempatWisata(
    nama: 'Kawah Putih Ciwidey',
    lokasi: 'Bandung Selatan',
    kategori: 'Alam',
    rating: 4.6,
    harga: 'Rp 30.000',
    ikon: Icons.volcano,
  ),
  TempatWisata(
    nama: 'Taman Sari Gua Sunyaragi',
    lokasi: 'Cirebon',
    kategori: 'Budaya',
    rating: 4.5,
    harga: 'Rp 15.000',
    ikon: Icons.castle,
  ),
  TempatWisata(
    nama: 'Keraton Kasepuhan',
    lokasi: 'Cirebon',
    kategori: 'Sejarah',
    rating: 4.6,
    harga: 'Rp 20.000',
    ikon: Icons.fort,
  ),
  TempatWisata(
    nama: 'Terasering Panyaweuyan',
    lokasi: 'Majalengka',
    kategori: 'Agrowisata',
    rating: 4.7,
    harga: 'Rp 15.000',
    ikon: Icons.grass,
  ),
  TempatWisata(
    nama: 'Curug Cipeuteuy',
    lokasi: 'Majalengka',
    kategori: 'Alam',
    rating: 4.6,
    harga: 'Rp 20.000',
    ikon: Icons.forest,
  ),
  TempatWisata(
    nama: 'Pantai Pangandaran',
    lokasi: 'Pangandaran',
    kategori: 'Pantai',
    rating: 4.7,
    harga: 'Rp 25.000',
    ikon: Icons.beach_access,
  ),
];

// =========================================================================
// 4. MATERIAL 3 THEME & THEMEMODE MANAGEMENT
// =========================================================================
ThemeData bangunTemaKatalog(Color seed, Brightness kecerahan) {
  final skema = ColorScheme.fromSeed(seedColor: seed, brightness: kecerahan);
  return ThemeData(
    useMaterial3: true,
    colorScheme: skema,
    appBarTheme: AppBarTheme(
      centerTitle: false,
      backgroundColor: skema.surfaceContainerHighest,
      foregroundColor: skema.onSurface,
      elevation: 0,
    ),
    // GANTI CardTheme MENJADI CardThemeData
    cardTheme: CardThemeData(
      color: skema.surfaceContainerLow,
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  );
}

class KatalogApp extends StatefulWidget {
  const KatalogApp({super.key});

  @override
  State<KatalogApp> createState() => _KatalogAppState();
}

class _KatalogAppState extends State<KatalogApp>
  ThemeMode _mode = ThemeMode.light;

  void _gantiMode() {
    setState(() {
      _mode = _mode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    const seed = Colors.teal;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Katalog Responsif',
      themeMode: _mode,
      theme: bangunTemaKatalog(seed, Brightness.light),
      darkTheme: bangunTemaKatalog(seed, Brightness.dark),
      home: HalamanUtamaKatalog(
        isDarkMode: _mode == ThemeMode.dark,
        onToggleTheme: _gantiMode,
      ),
    );
  }
}

// =========================================================================
// HALAMAN UTAMA: IMPLEMENTASI LAYOUTBUILDER & MEDIAQUERY
// =========================================================================
class HalamanUtamaKatalog extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const HalamanUtamaKatalog({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  State<HalamanUtamaKatalog> createState() => _HalamanUtamaKatalogState();
}

class _HalamanUtamaKatalogState extends State<HalamanUtamaKatalog> {
  int _kategoriIndex = 0;
  final List<String> _kategori = ['Semua', 'Alam', 'Danau', 'Sejarah', 'Gunung'];

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;

    // 3. MediaQuery untuk membaca ukuran global window & preferensi orientasi
    final media = MediaQuery.of(context);
    final lebarLayar = media.size.width;

    return Scaffold(
      backgroundColor: skema.surface,
      appBar: AppBar(
        title: const Text('Katalog Wisata Jabar'),
        actions: [
          // Indikator lebar MediaQuery di AppBar
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color: skema.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${lebarLayar.toStringAsFixed(0)} px',
                style: TextStyle(
                  color: skema.onPrimaryContainer,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: 'Ganti Mode',
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),
      // 2 & 3. LayoutBuilder untuk memilih layout berdasarkan lebar kontainer induk
      body: LayoutBuilder(
        builder: (context, constraints) {
          final lebar = constraints.maxWidth;

          if (lebar < 600) {
            // Layout 1: < 600 (ListView)
            return LayoutPonsel(daftar: _filterData());
          } else if (lebar < 840) {
            // Layout 2: 600 - 839 (GridView)
            return LayoutTablet(daftar: _filterData());
          } else {
            // Layout 3: >= 840 (Sidebar menu + Expanded GridView)
            return LayoutDesktop(
              daftar: _filterData(),
              kategori: _kategori,
              kategoriAktif: _kategoriIndex,
              onPilihKategori: (idx) => setState(() => _kategoriIndex = idx),
            );
          }
        },
      ),
    );
  }

  List<TempatWisata> _filterData() {
    if (_kategoriIndex == 0) return daftarWisata;
    final pilih = _kategori[_kategoriIndex];
    return daftarWisata.where((item) => item.kategori == pilih).toList();
  }
}

// =========================================================================
// LAYOUT 1: LEBAR < 600 (ListView Vertikal)
// =========================================================================
class LayoutPonsel extends StatelessWidget {
  final List<TempatWisata> daftar;
  const LayoutPonsel({super.key, required this.daftar});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: daftar.length,
      itemBuilder: (context, index) {
        final item = daftar[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            contentPadding: const EdgeInsets.all(12),
            leading: CircleAvatar(
              radius: 26,
              backgroundColor: skema.primaryContainer,
              child: Icon(item.ikon, color: skema.onPrimaryContainer),
            ),
            title: Text(
              item.nama,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: skema.onSurface,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(
                  '${item.lokasi} • ${item.kategori}',
                  style: TextStyle(color: skema.onSurfaceVariant),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.star, size: 16, color: skema.tertiary),
                    const SizedBox(width: 4),
                    Text(
                      '${item.rating}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: skema.onSurface,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      item.harga,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: skema.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// =========================================================================
// LAYOUT 2: LEBAR 600 - 839 (GridView)
// =========================================================================
class LayoutTablet extends StatelessWidget {
  final List<TempatWisata> daftar;
  const LayoutTablet({super.key, required this.daftar});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        childAspectRatio: 2.1,
      ),
      itemCount: daftar.length,
      itemBuilder: (context, index) => KartuItemGrid(item: daftar[index]),
    );
  }
}

// =========================================================================
// LAYOUT 3: LEBAR >= 840 (Sidebar Menu + Expanded GridView)
// =========================================================================
class LayoutDesktop extends StatelessWidget {
  final List<TempatWisata> daftar;
  final List<String> kategori;
  final int kategoriAktif;
  final ValueChanged<int> onPilihKategori;

  const LayoutDesktop({
    super.key,
    required this.daftar,
    required this.kategori,
    required this.kategoriAktif,
    required this.onPilihKategori,
  });

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;

    return Row(
      children: [
        // Sidebar Menu Samping
        Container(
          width: 240,
          color: skema.surfaceContainer,
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  'Kategori Wisata',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: skema.onSurface,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.builder(
                  itemCount: kategori.length,
                  itemBuilder: (context, idx) {
                    final aktif = idx == kategoriAktif;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: ListTile(
                        dense: true,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        tileColor: aktif ? skema.primaryContainer : null,
                        title: Text(
                          kategori[idx],
                          style: TextStyle(
                            fontWeight: aktif ? FontWeight.bold : FontWeight.normal,
                            color: aktif
                                ? skema.onPrimaryContainer
                                : skema.onSurfaceVariant,
                          ),
                        ),
                        leading: Icon(
                          Icons.folder_outlined,
                          color: aktif
                              ? skema.onPrimaryContainer
                              : skema.onSurfaceVariant,
                        ),
                        onTap: () => onPilihKategori(idx),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),

        // GridView utama dibungkus Expanded
        Expanded(
          child: daftar.isEmpty
              ? Center(
            child: Text(
              'Tidak ada destinasi di kategori ini',
              style: TextStyle(color: skema.onSurfaceVariant),
            ),
          )
              : GridView.builder(
            padding: const EdgeInsets.all(20),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 340,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.8,
            ),
            itemCount: daftar.length,
            itemBuilder: (context, index) =>
                KartuItemGrid(item: daftar[index]),
          ),
        ),
      ],
    );
  }
}

// =========================================================================
// KARTU ITEM GRID (Dapat dipakai ulang di Tablet & Desktop)
// =========================================================================
class KartuItemGrid extends StatelessWidget {
  final TempatWisata item;
  const KartuItemGrid({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: skema.secondaryContainer,
                  child: Icon(item.ikon, color: skema.onSecondaryContainer),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.nama,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: skema.onSurface,
                        ),
                      ),
                      Text(
                        item.lokasi,
                        style: TextStyle(
                          fontSize: 12,
                          color: skema.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: skema.tertiaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.star, size: 14, color: skema.onTertiaryContainer),
                      const SizedBox(width: 4),
                      Text(
                        '${item.rating}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: skema.onTertiaryContainer,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  item.harga,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: skema.primary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
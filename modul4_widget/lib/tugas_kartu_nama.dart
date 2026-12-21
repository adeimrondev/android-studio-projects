import 'package:flutter/material.dart';

void main() => runApp(const KartuNamaApp());

class KartuNamaApp extends StatefulWidget {
  const KartuNamaApp({super.key});

  @override
  State<KartuNamaApp> createState() => _KartuNamaAppState();
}

class _KartuNamaAppState extends State<KartuNamaApp> {
  // StatefulWidget: State untuk ganti tema (Dark / Light mode)
  bool _isDarkMode = false;

  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kartu Nama Digital',
      theme: _isDarkMode
          ? ThemeData.dark(useMaterial3: true)
          : ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: KartuNamaPage(
        isDarkMode: _isDarkMode,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}

class KartuNamaPage extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const KartuNamaPage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  State<KartuNamaPage> createState() => _KartuNamaPageState();
}

class _KartuNamaPageState extends State<KartuNamaPage> {
  // State untuk tombol suka (like counter)
  int _jumlahSuka = 0;
  bool _sudahSuka = false;

  void _tekanSuka() {
    setState(() {
      if (_sudahSuka) {
        _jumlahSuka--;
        _sudahSuka = false;
      } else {
        _jumlahSuka++;
        _sudahSuka = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final cardColor = widget.isDarkMode ? Colors.grey[850] : Colors.white;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kartu Nama Digital'),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Ganti Tema',
            icon: Icon(
              widget.isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),
      // SingleChildScrollView mencegah error overflow
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Container(
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(24),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 16,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // 1 & 4. Stack: Banner + Foto Profil Bulat
                  Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.center,
                    children: [
                      // Banner Atas
                      Container(
                        height: 130,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: widget.isDarkMode
                                ? [Colors.indigo.shade900, Colors.deepPurple.shade900]
                                : [Colors.indigo.shade600, Colors.blue.shade400],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(24),
                          ),
                        ),
                      ),
                      // Foto Profil dari Aset berbentuk Lingkaran
                      Positioned(
                        top: 75,
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: cardColor!,
                              width: 4,
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 8,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              'assets/images/foto1.jpg',
                              width: 110,
                              height: 110,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  CircleAvatar(
                                    radius: 55,
                                    backgroundColor: Colors.indigo.shade100,
                                    child: const Icon(
                                      Icons.person,
                                      size: 60,
                                      color: Colors.indigo,
                                    ),
                                  ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 65),

                  // 5. Nama, NIM, dan Prodi
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        const Text(
                          'Ade Imron',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.indigo.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            'NIM: 20240810003',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Colors.indigo,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Teknik Informatika • Universitas Kuningan',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Tombol Suka (StatefulWidget Action)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              onPressed: _tekanSuka,
                              icon: Icon(
                                _sudahSuka ? Icons.favorite : Icons.favorite_border,
                                color: _sudahSuka ? Colors.red : Colors.grey,
                              ),
                            ),
                            Text(
                              '$_jumlahSuka Suka',
                              style: const TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),

                        const Divider(height: 28),

                        // Kutipan / Motto
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: widget.isDarkMode
                                ? Colors.grey[800]
                                : Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.indigo.withOpacity(0.2),
                            ),
                          ),
                          child: const Column(
                            children: [
                              Icon(Icons.format_quote, color: Colors.indigo, size: 28),
                              Text(
                                '"Disiplin dan konsistensi mengubah kode sederhana menjadi solusi yang berdampak."',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontStyle: FontStyle.italic,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // 2. Menggunakan StatelessWidget buatan sendiri yang reusable
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Kontak & Tautan',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Tiga Item Kontak
                        const ItemKontak(
                          ikon: Icons.email_outlined,
                          judul: 'Email',
                          nilai: 'adeimron@uniku.ac.id',
                          warnaIkon: Colors.redAccent,
                        ),
                        const ItemKontak(
                          ikon: Icons.phone_android_outlined,
                          judul: 'WhatsApp / Telepon',
                          nilai: '+62 858-1497-5210',
                          warnaIkon: Colors.green,
                        ),
                        const ItemKontak(
                          ikon: Icons.language_outlined,
                          judul: 'Website Portofolio',
                          nilai: 'adeimron.my.id',
                          warnaIkon: Colors.blue,
                        ),

                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// -------------------------------------------------------------
// 2. StatelessWidget Reusable dengan Parameter
// -------------------------------------------------------------
class ItemKontak extends StatelessWidget {
  final IconData ikon;
  final String judul;
  final String nilai;
  final Color warnaIkon;

  const ItemKontak({
    super.key,
    required this.ikon,
    required this.judul,
    required this.nilai,
    required this.warnaIkon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).dividerColor.withOpacity(0.15),
        ),
      ),
      child: Row(]
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: warnaIkon.withOpacity(0.12),
            child: Icon(ikon, color: warnaIkon, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  judul,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
                Text(
                  nilai,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

// Satu fungsi membangun tema terang maupun gelap dari warna benih
ThemeData bangunTema(Color seed, Brightness kecerahan) {
  final skema = ColorScheme.fromSeed(seedColor: seed, brightness: kecerahan);
  return ThemeData(
    useMaterial3: true,
    colorScheme: skema,
    appBarTheme: const AppBarTheme(
      centerTitle: true,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _mode = ThemeMode.system;
  Color _seed = Colors.indigo;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: _mode,
      theme: bangunTema(_seed, Brightness.light),
      darkTheme: bangunTema(_seed, Brightness.dark),
      home: HalamanTema(
        mode: _mode,
        seed: _seed,
        onMode: (baru) => setState(() => _mode = baru),
        onSeed: (baru) => setState(() => _seed = baru),
      ),
    );
  }
}

class KotakWarna extends StatelessWidget {
  final String label;
  final Color latar;
  final Color teks;

  const KotakWarna({
    super.key,
    required this.label,
    required this.latar,
    required this.teks,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      padding: const EdgeInsets.symmetric(vertical: 14),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: latar,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(label, style: TextStyle(color: teks)),
    );
  }
}

class HalamanTema extends StatelessWidget {
  final ThemeMode mode;
  final Color seed;
  final ValueChanged<ThemeMode> onMode;
  final ValueChanged<Color> onSeed;

  const HalamanTema({
    super.key,
    required this.mode,
    required this.seed,
    required this.onMode,
    required this.onSeed,
  });

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final skema = tema.colorScheme;
    const pilihanWarna = [
      Colors.indigo,
      Colors.teal,
      Colors.deepOrange,
      Colors.pink,
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Material 3 dan Tema')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Tema aplikasi', style: tema.textTheme.headlineMedium),
          const SizedBox(height: 16),
          Text('Mode tampilan', style: tema.textTheme.titleMedium),
          const SizedBox(height: 8),
          SegmentedButton<ThemeMode>(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(value: ThemeMode.system, label: Text('Sistem')),
              ButtonSegment(value: ThemeMode.light, label: Text('Terang')),
              ButtonSegment(value: ThemeMode.dark, label: Text('Gelap')),
            ],
            selected: {mode},
            onSelectionChanged: (pilihan) => onMode(pilihan.first),
          ),
          const SizedBox(height: 16),
          Text('Warna benih (seed)', style: tema.textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 12,
            children: [
              for (final c in pilihanWarna)
                InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () => onSeed(c),
                  child: CircleAvatar(
                    backgroundColor: c,
                    child: seed == c
                        ? const Icon(Icons.check, color: Colors.white)
                        : null,
                  ),
                ),
            ],
          ),
          const Divider(height: 32),
          Text('Peran warna ColorScheme', style: tema.textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              KotakWarna(
                label: 'primary',
                latar: skema.primary,
                teks: skema.onPrimary,
              ),
              KotakWarna(
                label: 'primaryContainer',
                latar: skema.primaryContainer,
                teks: skema.onPrimaryContainer,
              ),
              KotakWarna(
                label: 'secondary',
                latar: skema.secondary,
                teks: skema.onSecondary,
              ),
              KotakWarna(
                label: 'tertiary',
                latar: skema.tertiary,
                teks: skema.onTertiary,
              ),
              KotakWarna(
                label: 'error',
                latar: skema.error,
                teks: skema.onError,
              ),
              KotakWarna(
                label: 'surface',
                latar: skema.surfaceContainerHighest,
                teks: skema.onSurface,
              ),
            ],
          ),
          const Divider(height: 32),
          Text('Komponen', style: tema.textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ElevatedButton(onPressed: () {}, child: const Text('Elevated')),
              FilledButton(onPressed: () {}, child: const Text('Filled')),
              OutlinedButton(onPressed: () {}, child: const Text('Outlined')),
              TextButton(onPressed: () {}, child: const Text('Text')),
            ],
          ),
          const SizedBox(height: 16),
          const TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Nama',
              prefixIcon: Icon(Icons.person),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.dark_mode),
              title: const Text('Card dan ListTile'),
              subtitle: Text('Mode saat ini: ${mode.name}'),
            ),
          ),
        ],
      ),
    );
  }
}
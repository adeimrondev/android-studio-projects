import 'package:flutter/material.dart';
import '../widgets/produk_grid.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _menu = 0;
  bool _temaAdaptif = false; // status toggle switch

  void _pilihMenu(int i) => setState(() => _menu = i);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final lebar = c.maxWidth; // breakpoint 600 & 840 dp
        if (lebar < 600) return _tampilanMobile(lebar);
        return _tampilanLebar(lebar, desktop: lebar >= 840);
      },
    );
  }

  // Widget tombol Switch Adaptif yang ditaruh di AppBar
  Widget _tombolSwitchAdaptif() {
    return Row(
      children: [
        const Icon(Icons.palette, size: 20),
        Switch.adaptive(
          value: _temaAdaptif,
          onChanged: (val) => setState(() => _temaAdaptif = val),
        ),
      ],
    );
  }

  // Tampilan Ponsel (< 600 dp)
  Widget _tampilanMobile(double lebar) => Scaffold(
    appBar: AppBar(
      title: Text('Mobile · ${lebar.toInt()} dp'),
      actions: [_tombolSwitchAdaptif()],
    ),
    body: const ProdukGrid(kolom: 2),
    bottomNavigationBar: NavigationBar(
      selectedIndex: _menu,
      onDestinationSelected: _pilihMenu,
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home), label: 'Beranda'),
        NavigationDestination(icon: Icon(Icons.store), label: 'Produk'),
        NavigationDestination(icon: Icon(Icons.person), label: 'Akun'),
      ],
    ),
  );

  // Tampilan Tablet & Desktop (>= 600 dp)
  Widget _tampilanLebar(double lebar, {required bool desktop}) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${desktop ? 'Desktop' : 'Tablet'} · ${lebar.toInt()} dp'),
        actions: [_tombolSwitchAdaptif()],
      ),
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _menu,
            onDestinationSelected: _pilihMenu,
            extended: desktop,
            labelType: desktop ? null : NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.home),
                label: Text('Beranda'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.store),
                label: Text('Produk'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.person),
                label: Text('Akun'),
              ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(
            child: ProdukGrid(kolom: desktop ? 5 : 3),
          ),
        ],
      ),
    );
  }
}
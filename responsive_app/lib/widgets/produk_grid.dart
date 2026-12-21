import 'package:flutter/material.dart';
import '../data/produk.dart';

class ProdukGrid extends StatelessWidget {
  const ProdukGrid({super.key, required this.kolom});

  final int kolom; // jumlah kolom grid

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: kolom,
      padding: const EdgeInsets.all(12),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      children: [
        for (final nama in daftarProduk)
          Card(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.storefront, size: 40),
                const SizedBox(height: 8),
                Text(nama, textAlign: TextAlign.center),
              ],
            ),
          ),
      ],
    );
  }
}
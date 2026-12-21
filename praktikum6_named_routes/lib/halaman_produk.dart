import 'package:flutter/material.dart';

class HalamanProduk extends StatelessWidget {
  final int id;
  final String nama;

  const HalamanProduk({
    super.key,
    required this.id,
    required this.nama,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Produk #$id')),
      body: Center(
        child: Text(
          nama,
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
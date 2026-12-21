import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Text dan Icon')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Teks biasa'),
              const Text(
                'Teks dengan gaya',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                  letterSpacing: 1.5,
                ),
              ),
              const Text(
                'Teks miring bergaris bawah',
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  decoration: TextDecoration.underline,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Teks panjang ini dibatasi dua baris saja. Sisanya dipotong '
                    'dan diganti tanda elipsis agar tampilan tetap rapi pada '
                    'layar yang kecil.',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              // Beberapa gaya dalam satu paragraf
              const Text.rich(
                TextSpan(
                  text: 'Halo, ',
                  children: [
                    TextSpan(
                      text: 'Flutter',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    TextSpan(text: '!'),
                  ],
                ),
              ),
              const Divider(height: 32),
              const Text('Icon:'),
              const SizedBox(height: 8),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Icon(Icons.favorite, color: Colors.red, size: 40),
                  Icon(Icons.star, color: Colors.amber, size: 40),
                  Icon(Icons.email, color: Colors.blue, size: 40),
                  Icon(Icons.phone, color: Colors.green, size: 40),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
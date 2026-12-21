import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Imgae dan Container')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const Text('1. Image.network'),
              const SizedBox(height: 8),
              Image.network(
                'https://picsum.photos/id/237/200/200',
                width: 150,
                height: 150,
                fit: BoxFit.cover,
                errorBuilder: (context, errpr, stackTrace) =>
                    const Icon(Icons.broken_image, size: 64),
              ),
              const SizedBox(height: 16),
              const Text('2. Image.asset dengan ClipOval'),
              const SizedBox(height: 8),
              ClipOval(
                child: Image.asset(
                  'assets/images/foto.jpg',
                  width: 120,
                  height: 120,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.person, size: 64),
                ),
              ),
              const SizedBox(height: 16),
              const Text('3. Container dengan dekorasi'),
              Container(
                width: 220,
                height: 100,
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.all(12),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.blue, width: 2),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 6,
                      offset: Offset(2, 4),
                    ),
                  ],
                ),
                child: const Text('Container', style: TextStyle(fontSize: 20)),
              ),
              const Text('4. Container sederhana (hanya color)'),
              const SizedBox(height: 8),
              Container(
                width: 220,
                height: 50,
                color: Colors.amber,
                child: const Center(child: Text('Hanya color')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
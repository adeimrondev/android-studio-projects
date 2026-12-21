import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Stack')),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Banner + avatar yang menumpuk
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 140,
                    width: double.infinity,
                    color: Colors.indigo,
                  ),
                  const Positioned(
                    top: 12,
                    right: 12,
                    child: Icon(Icons.settings, color: Colors.white),
                  ),
                  const Positioned(
                    left: 24,
                    top: 90,
                    child: CircleAvatar(
                      radius: 48,
                      backgroundColor: Colors.white,
                      child: CircleAvatar(
                        radius: 42,
                        backgroundColor: Colors.orange,
                        child: Icon(Icons.person, size: 48, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 60),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  'Budi Santoso',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
              const Divider(height: 40),
              const Padding(
                padding: EdgeInsets.only(left: 24),
                child: Text('Urutan tumpukan (terakhir = paling atas)'),
              ),
              const SizedBox(height: 8),
              Center(
                child: SizedBox(
                  width: 140,
                  height: 140,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(width: 140, height: 140, color: Colors.red),
                      Container(width: 90, height: 90, color: Colors.green),
                      Container(width: 40, height: 40, color: Colors.blue),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
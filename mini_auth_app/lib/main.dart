import 'package:flutter/material.dart';
import 'router.dart';

void main() => runApp(const MiniAuthApp());

class MiniAuthApp extends StatelessWidget {
  const MiniAuthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Mini Auth App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      routerConfig: appRouter,
    );
  }
}
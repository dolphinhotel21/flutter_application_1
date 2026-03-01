// lib/main.dart
import 'package:flutter/material.dart';
import 'screens/title_screen.dart';

void main() {
  runApp(const SaladKingdomApp());
}

class SaladKingdomApp extends StatelessWidget {
  const SaladKingdomApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'サラダの国のトマト姫',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const TitleScreen(), // 最初に表示する画面
    );
  }
}

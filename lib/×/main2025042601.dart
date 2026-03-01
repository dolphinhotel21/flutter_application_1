import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'セルフトレーニングチェック',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const TrainingCheckPage(),
    );
  }
}

class TrainingCheckPage extends StatelessWidget {
  const TrainingCheckPage({super.key});

  void _showMessage(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('お知らせ'),
        content: Text(message),
        actions: [
          TextButton(
            child: const Text('OK'),
            onPressed: () => Navigator.of(ctx).pop(),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('セルフトレーニングチェック'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '今日のトレーニングをしましたか？',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text('やった！'),
              onPressed: () {
                _showMessage(context, '素晴らしいですね！この調子で頑張りましょう。');
              },
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              child: const Text('まだ...'),
              onPressed: () {
                _showMessage(context, '無理せず、できる時に少しずつやっていきましょう！');
              },
            ),
          ],
        ),
      ),
    );
  }
}

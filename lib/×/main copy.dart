import 'package:flutter/material.dart';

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
      home: const TitleScreen(),
    );
  }
}

class TitleScreen extends StatelessWidget {
  const TitleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightGreen[100],
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Column(
              children: [
                Expanded(
                  child: Center(
                    child: Image.asset(
                      'assets/images/title.png',
                      fit: BoxFit.contain,
                      width: constraints.maxWidth,
                      height: constraints.maxHeight * 0.85,
                      errorBuilder: (context, error, stackTrace) {
                        return const Text(
                          'タイトル画像が読み込めません',
                          style: TextStyle(color: Colors.red),
                        );
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ElevatedButton(
                    onPressed: () {
                      debugPrint("✅ ゲーム開始ボタンが押されました");
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            debugPrint("📘 GameStartScreen に遷移します");
                            return const GameStartScreen();
                          },
                        ),
                      );
                    },
                    child: const Text('ゲームを始める'),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class GameStartScreen extends StatelessWidget {
  const GameStartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint("📍 GameStartScreen.build 実行");
    return Scaffold(
      backgroundColor: Colors.green[50],
      appBar: AppBar(
        title: const Text('サラダ王国の村'),
        backgroundColor: Colors.green,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Image.asset(
              'assets/images/map1.png',
              fit: BoxFit.contain,
              height: 250,
              errorBuilder: (context, error, stackTrace) {
                return const Text(
                  'マップ画像が読み込めません',
                  style: TextStyle(color: Colors.red),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.0),
            child: Text(
              'ここはサラダ王国の小さな村。\nある日、トマト姫がカビールにさらわれた！\nあなたは冒険者として呼び出された…',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18),
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {
              // 次のシーンへ（後で実装）
              debugPrint("➡️ 次へボタンが押されました（まだ未実装）");
            },
            child: const Text('次へ'),
          ),
        ],
      ),
    );
  }
}

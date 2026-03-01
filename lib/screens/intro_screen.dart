import 'package:flutter/material.dart';
import 'village_screen.dart';

class IntroScreen extends StatefulWidget {
  final String playerName;

  const IntroScreen({super.key, required this.playerName});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  String _displayedText = '';
  int _charIndex = 0;
  late final String _fullText;

  @override
  void initState() {
    super.initState();
    _fullText = '''
ようこそ、${widget.playerName} さん。

ここはサラダ王国。かつて平和だったこの国に、カビの悪魔カビールの影が忍び寄っていた。

ある日、トマト姫がさらわれてしまった！

${widget.playerName} さん、どうか彼女を助けてください！
''';
    _startTyping();
  }

  void _startTyping() {
    Future.delayed(const Duration(milliseconds: 40), () {
      if (_charIndex < _fullText.length) {
        setState(() {
          _displayedText += _fullText[_charIndex];
          _charIndex++;
        });
        _startTyping();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      appBar: AppBar(
        title: const Text('物語のはじまり'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // 左寄せにする
          children: [
            Text(
              _displayedText,
              style: const TextStyle(fontSize: 18),
              textAlign: TextAlign.left, // テキスト左揃え
            ),
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                onPressed: _charIndex < _fullText.length
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                VillageScreen(playerName: widget.playerName),
                          ),
                        );
                      },
                child: const Text('村へ向かう'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

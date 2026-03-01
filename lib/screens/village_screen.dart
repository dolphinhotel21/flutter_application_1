import 'package:flutter/material.dart';
import '../widgets/command_panel.dart';

class VillageScreen extends StatefulWidget {
  final String playerName;
  const VillageScreen({super.key, required this.playerName});

  @override
  State<VillageScreen> createState() => _VillageScreenState();
}

class _VillageScreenState extends State<VillageScreen> {
  String _message = 'キュウリ隊長がこちらを見ている。';

  void _handleCommand(String command) {
    setState(() {
      switch (command) {
        case '話す':
          _message = '「${widget.playerName}さん、トマト姫がさらわれました！助けてください！」';
          break;
        case '調べる':
          _message = '村は静まり返っている。遠くで鳥の鳴き声が聞こえる。';
          break;
        case '進む':
          _message = 'あなたは村の外へと足を踏み出した…。';
          break;
        default:
          _message = '……';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('サラダ王国の村'),
        backgroundColor: Colors.green,
      ),
      backgroundColor: Colors.green[50],
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/cucumber_captain.png',
                    height: 180,
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      _message,
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                ],
              ),
            ),
          ),
          CommandPanel(
            commands: const ['話す', '調べる', '進む'],
            onCommandSelected: _handleCommand,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class CommandPanel extends StatelessWidget {
  final List<String> commands;
  final void Function(String) onCommandSelected;

  const CommandPanel({
    super.key,
    required this.commands,
    required this.onCommandSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.lightGreen[200],
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Wrap(
        alignment: WrapAlignment.start,
        spacing: 8.0,
        runSpacing: 8.0,
        children: commands.map((command) {
          return ElevatedButton(
            onPressed: () => onCommandSelected(command),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(80, 40),
              backgroundColor: Colors.green[700],
              foregroundColor: Colors.white,
              textStyle: const TextStyle(fontWeight: FontWeight.bold),
            ),
            child: Text(command),
          );
        }).toList(),
      ),
    );
  }
}

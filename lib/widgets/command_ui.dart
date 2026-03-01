import 'package:flutter/material.dart';

class CommandUI extends StatelessWidget {
  final List<String> commands;
  final void Function(String) onCommandSelected;

  const CommandUI({
    super.key,
    required this.commands,
    required this.onCommandSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
      child: Wrap(
        alignment: WrapAlignment.start,
        spacing: 8.0,
        runSpacing: 8.0,
        children: commands.map((command) {
          return SizedBox(
            height: 36,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                backgroundColor: Colors.green.shade200,
                foregroundColor: Colors.black,
                textStyle: const TextStyle(fontSize: 12),
              ),
              onPressed: () => onCommandSelected(command),
              child: Text(command),
            ),
          );
        }).toList(),
      ),
    );
  }
}

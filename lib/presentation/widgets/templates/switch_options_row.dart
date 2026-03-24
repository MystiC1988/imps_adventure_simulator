import 'package:flutter/material.dart';
import 'package:imps_adventure_simulator/presentation/widgets/dialogs/hint_dialog.dart';

class SwitchOptionRow extends StatelessWidget {
  final String text;
  final String hint;
  final bool value;
  final Function(bool) onChanged;
  const SwitchOptionRow({
    super.key,
    required this.text,
    required this.hint,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.info, color: Color.fromARGB(255, 166, 36, 0)),
          onPressed: () => showDialog<String>(
            context: context,
            builder: (BuildContext context) => HintDialog(hintText: hint),
          ),
        ),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontFamily: 'poetsenone',
              fontSize: 14,
            ),
          ),
        ),
        Switch(
            value: value,
            // activeColor: const Color.fromARGB(255, 190, 82, 0),
            thumbColor:
                WidgetStateProperty.all(const Color.fromARGB(255, 166, 36, 0)),
            onChanged: onChanged),
      ],
    );
  }
}

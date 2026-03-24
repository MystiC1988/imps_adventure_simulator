import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HintDialog extends StatelessWidget {
  final String hintText;
  const HintDialog({
    super.key,
    required this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 4,
      shape: RoundedRectangleBorder(
        side: const BorderSide(
          color: Color.fromARGB(255, 90, 23, 5),
          width: 2,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      backgroundColor: const Color.fromARGB(255, 244, 220, 202),
      shadowColor: const Color.fromARGB(255, 255, 224, 178),
      insetAnimationDuration: const Duration(milliseconds: 300),
      insetPadding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: const Color.fromARGB(255, 255, 221, 169)
                  .withValues(alpha: 0.5),
              spreadRadius: 5,
              blurRadius: 15,
            ),
          ],
        ),
        child: Padding(
          padding:
              const EdgeInsets.only(top: 20, bottom: 0, left: 20, right: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(hintText,
                  style: const TextStyle(
                    fontFamily: 'poetsenone',
                    fontSize: 14,
                  )),
              IconButton(
                icon: const Icon(Icons.cancel,
                    color: Color.fromARGB(255, 166, 36, 0)),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

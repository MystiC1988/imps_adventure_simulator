import 'package:flutter/material.dart';

class FooterBlock extends StatelessWidget {
  const FooterBlock({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 60,
      color: const Color.fromARGB(0, 0, 0, 0),
      child: const Column(
        children: [
          Text(
            'Imp\'s Simulator - 2025',
            style: TextStyle(
              fontFamily: 'poetsenone',
              fontSize: 12,
              color: Color.fromARGB(192, 255, 255, 255),
            ),
          ),
          Text(
            'by Osvaldo Martinez',
            style: TextStyle(
              fontFamily: 'poetsenone',
              fontSize: 12,
              color: Color.fromARGB(192, 255, 255, 255),
            ),
          ),
        ],
      ),
    );
  }
}

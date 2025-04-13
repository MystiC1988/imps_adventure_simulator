import 'package:flutter/material.dart';

enum KioskType {
  blue,
  red,
}

class BoxKiosk extends StatelessWidget {
  final String title;
  final KioskType type;
  final double bodyPadding;
  final List<Widget> body;
  const BoxKiosk({
    super.key,
    required this.title,
    required this.body,
    this.type = KioskType.red,
    this.bodyPadding = 20,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(children: [
        Container(
          constraints: const BoxConstraints(minHeight: 300),
          width: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assets/images/kiosco.png'),
                fit: BoxFit.fill),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 70, left: 12, right: 12),
                child: Text(
                  title.toUpperCase(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontFamily: 'poetsenone',
                      fontSize: 18,
                      color: Color.fromARGB(255, 255, 255, 255)),
                ),
              ),
              Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: bodyPadding, vertical: 10),
                child: Column(
                  children: body,
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ]),
    );
  }
}

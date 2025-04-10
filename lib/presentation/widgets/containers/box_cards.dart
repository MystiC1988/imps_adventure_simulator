import 'package:flutter/material.dart';

class BoxCards extends StatelessWidget {
  final String title;
  final double bodyPadding;
  final List<Widget> body;
  const BoxCards({
    super.key,
    required this.title,
    required this.body,
    this.bodyPadding = 20,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(children: [
        Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assets/images/box_cards.png'),
                fit: BoxFit.fill),
          ),
          child: Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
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

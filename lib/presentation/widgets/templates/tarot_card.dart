import 'package:flutter/material.dart';

class TarotCard extends StatelessWidget {
  final AssetImage image;
  final String title;
  final String description;
  const TarotCard({
    super.key,
    required this.image,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        width: MediaQuery.of(context).size.width * 0.25,
        height: MediaQuery.of(context).size.width * 0.25 * (170 / 110),
        decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage('assets/images/cards/card_container.png'),
              fit: BoxFit.fill),
        ),
        child: Column(
          children: [
            const SizedBox(
              height: 5,
            ),
            Image(image: image, height: 80),
            const SizedBox(
              height: 2,
            ),
            Text(title,
                style: const TextStyle(fontFamily: 'poetsenone', fontSize: 11)),
            const SizedBox(
              height: 2,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontFamily: 'poetsenone',
                      fontSize: 8,
                      color: Color.fromARGB(255, 90, 43, 5))),
            ),
          ],
        ));
  }
}

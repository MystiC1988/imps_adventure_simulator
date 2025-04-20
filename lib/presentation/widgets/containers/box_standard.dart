import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

class BoxStandard extends StatelessWidget {
  final String title;
  final double bodyPadding;
  final bool compactFooter;
  final List<Widget> body;
  final List<Widget> footer;
  final bool animateTitle;
  const BoxStandard({
    super.key,
    required this.title,
    required this.body,
    required this.footer,
    this.compactFooter = false,
    this.bodyPadding = 20,
    this.animateTitle = false,
  });

  @override
  Widget build(BuildContext context) {
    return FadeIn(
      duration: const Duration(milliseconds: 1000),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: 50,
            decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('assets/images/box_1_header.png'),
                  fit: BoxFit.fill),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
              child: animateTitle
                  ? Pulse(
                      infinite: true,
                      duration: const Duration(milliseconds: 3000),
                      to: 1.05,
                      child: Text(
                        title.toUpperCase(),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontFamily: 'poetsenone',
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                    )
                  : Text(
                      title.toUpperCase(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: 'poetsenone',
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),
            ),
          ),
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('assets/images/box_1_body.png'),
                  fit: BoxFit.fill),
            ),
            child: SingleChildScrollView(
              physics: const NeverScrollableScrollPhysics(),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: bodyPadding,
                ),
                child: Column(
                  children: [...body],
                ),
              ),
            ),
          ),
          Container(
            width: double.infinity,
            height: compactFooter ? 20 : 60,
            decoration: BoxDecoration(
              image: DecorationImage(
                  image: compactFooter
                      ? const AssetImage('assets/images/box_1_footer_small.png')
                      : const AssetImage('assets/images/box_1_footer_big.png'),
                  fit: BoxFit.fill),
            ),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [...footer],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

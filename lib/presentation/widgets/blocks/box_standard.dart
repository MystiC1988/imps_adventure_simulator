import 'package:flutter/material.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';

class BoxStandard extends StatelessWidget {
  final String title;
  final double height;
  final bool compactFooter;
  final List<Widget> body;
  final List<Widget> footer;
  const BoxStandard({
    super.key,
    required this.title,
    required this.body,
    required this.footer,
    required this.height,
    this.compactFooter = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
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
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 5),
            child: Text(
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
          height: height,
          decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assets/images/box_1_body.png'),
                fit: BoxFit.fill),
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [...body],
            ),
          ),
        ),
        Container(
          width: double.infinity,
          height: compactFooter ? 30 : 60,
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
    );
  }
}

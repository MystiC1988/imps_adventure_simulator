import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/widgets/containers/box_standard.dart';

class DonateInfoBlock extends StatelessWidget {
  const DonateInfoBlock({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BoxStandard(
      title: "donate".tr,
      body: [
        const Image(
          image: AssetImage('assets/images/dontions.png'),
          width: 130,
        ),
        Text(
          'donate_text1'.tr,
          style: const TextStyle(
              fontFamily: "poetsenone",
              fontSize: 18,
              color: Color.fromARGB(255, 171, 46, 1)),
        ),
        const SizedBox(height: 20),
        Text(
          'donate_text2'.tr,
          textAlign: TextAlign.center,
          style: const TextStyle(fontFamily: "poetsenone", fontSize: 14),
        ),
        const SizedBox(height: 20),
      ],
      footer: const [],
      compactFooter: true,
      bodyPadding: 30,
    );
  }
}

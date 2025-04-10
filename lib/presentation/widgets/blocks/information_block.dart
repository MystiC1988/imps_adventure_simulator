import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/widgets/containers/box_standard.dart';

class InformationBlock extends StatelessWidget {
  const InformationBlock({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BoxStandard(
        bodyPadding: 30,
        title: 'information'.tr,
        body: [
          Text("hint1".tr, style: const TextStyle(fontFamily: "poetsenone")),
          const SizedBox(height: 10),
          Text("hint2".tr, style: const TextStyle(fontFamily: "poetsenone")),
          const SizedBox(height: 10),
          Text("hint3".tr, style: const TextStyle(fontFamily: "poetsenone")),
        ],
        footer: const [],
        compactFooter: true);
  }
}

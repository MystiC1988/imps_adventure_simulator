import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/widgets/containers/box_standard.dart';

class InfoBlock extends StatelessWidget {
  const InfoBlock({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BoxStandard(
      title: "about_this_app".tr,
      body: [
        Text('about_app_info'.tr,
            style: const TextStyle(fontFamily: "poetsenone", fontSize: 14)),
      ],
      footer: const [],
      bodyPadding: 30,
      compactFooter: true,
    );
  }
}

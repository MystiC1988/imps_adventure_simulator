import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/utils/email_utils.dart';
import 'package:imps_adventure_simulator/presentation/widgets/buttons/custom_text_button.dart';
import 'package:lottie/lottie.dart';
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
        Lottie.asset(
          'assets/lotties/developer.json',
          height: 180,
          fit: BoxFit.fill,
        ),
        Text('about_app_info'.tr,
            style: const TextStyle(fontFamily: "poetsenone", fontSize: 14)),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: () {
            EmailUtils.sendEmail(subject: 'I need help');
          },
          child: const Text("impsimulator@omv88.dev",
              style: TextStyle(
                  fontFamily: "poetsenone",
                  fontSize: 16,
                  color: Color.fromARGB(255, 128, 11, 0))),
        ),
        const SizedBox(height: 10),
        Text('help_text_6'.tr,
            style: const TextStyle(fontFamily: "poetsenone", fontSize: 14)),
        const SizedBox(height: 10),
        CustomTextButton(
            onPressed: () {
              Get.toNamed('/donate');
            },
            text: "Donations")
      ],
      footer: const [],
      bodyPadding: 30,
      compactFooter: true,
    );
  }
}

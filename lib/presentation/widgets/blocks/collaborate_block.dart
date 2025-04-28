import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/utils/email_utils.dart';
import 'package:imps_adventure_simulator/presentation/widgets/buttons/custom_text_button.dart';
import 'package:imps_adventure_simulator/presentation/widgets/containers/box_kiosk.dart';

class CollaborateBlock extends StatelessWidget {
  const CollaborateBlock({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BoxKiosk(
        title: "collaborate_title".tr,
        bodyPadding: 30,
        height: 340,
        type: KioskType.blue,
        body: [
          Text(
            'collaborate'.tr,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'poetsenone',
              color: Color.fromARGB(255, 255, 176, 41),
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 10),
          CustomTextButton(
              onPressed: () {
                EmailUtils.sendEmail(subject: 'I want to collaborate');
              },
              width: 150,
              text: "collaborate_email".tr)
        ]);
  }
}

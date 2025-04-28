import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/utils/email_utils.dart';
import 'package:imps_adventure_simulator/presentation/widgets/buttons/custom_text_button.dart';
import 'package:imps_adventure_simulator/presentation/widgets/containers/box_standard.dart';

class HelpBlock extends StatelessWidget {
  const HelpBlock({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BoxStandard(
      title: "Help",
      body: [
        Text('help_text_1'.tr,
            style: const TextStyle(fontFamily: "poetsenone", fontSize: 14)),
        Text('parameters'.tr,
            style: const TextStyle(fontFamily: "poetsenone", fontSize: 14)),
        const SizedBox(height: 10),
        Row(
          children: [
            const Image(
                image: AssetImage('assets/images/textfield_dice_normal.png'),
                width: 100),
            const SizedBox(
              width: 10,
            ),
            Expanded(
                child: Text('help_parameters_3'.tr,
                    style: const TextStyle(
                        fontFamily: "poetsenone", fontSize: 12)))
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const Image(
                image: AssetImage('assets/images/textfield_dice_lucky.png'),
                width: 100),
            const SizedBox(
              width: 10,
            ),
            Expanded(
                child: Text('help_parameters_4'.tr,
                    style: const TextStyle(
                        fontFamily: "poetsenone", fontSize: 12)))
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const Image(
                image: AssetImage('assets/images/textfield_position.png'),
                width: 100),
            const SizedBox(
              width: 10,
            ),
            Expanded(
                child: Text('help_parameters_1'.tr,
                    style: const TextStyle(
                        fontFamily: "poetsenone", fontSize: 12)))
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const Image(
                image: AssetImage('assets/images/textfield_stars_number.png'),
                width: 100),
            const SizedBox(
              width: 10,
            ),
            Expanded(
                child: Text('help_parameters_2'.tr,
                    style: const TextStyle(
                        fontFamily: "poetsenone", fontSize: 12)))
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const Image(
                image: AssetImage('assets/images/textfield_mushrooms_4.png'),
                width: 57),
            const SizedBox(
              width: 10,
            ),
            Expanded(
                child: Text('help_parameters_5'.tr,
                    style: const TextStyle(
                        fontFamily: "poetsenone", fontSize: 12)))
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const Image(
                image: AssetImage('assets/images/textfield_mushrooms_11.png'),
                width: 57),
            const SizedBox(
              width: 10,
            ),
            Expanded(
                child: Text('help_parameters_7'.tr,
                    style: const TextStyle(
                        fontFamily: "poetsenone", fontSize: 12)))
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const Image(
                image: AssetImage('assets/images/textfield_mushrooms_18.png'),
                width: 57),
            const SizedBox(
              width: 10,
            ),
            Expanded(
                child: Text('help_parameters_8'.tr,
                    style: const TextStyle(
                        fontFamily: "poetsenone", fontSize: 12)))
          ],
        ),
        const SizedBox(height: 10),
        const Image(image: AssetImage('assets/images/no_cards.png')),
        const SizedBox(height: 10),
        Text('activeCardsHelp'.tr,
            style: const TextStyle(fontFamily: "poetsenone", fontSize: 12)),
        const SizedBox(height: 10),
        Text('board_positions'.tr,
            style: const TextStyle(fontFamily: "poetsenone", fontSize: 14)),
        const SizedBox(height: 10),
        const Image(image: AssetImage('assets/images/map.png')),
        const SizedBox(height: 10),
        Text('help_text_3'.tr,
            style: const TextStyle(fontFamily: "poetsenone", fontSize: 14)),
        const SizedBox(height: 10),
        Text('help_text_4'.tr,
            style: const TextStyle(fontFamily: "poetsenone", fontSize: 14)),
        const SizedBox(height: 10),
        Text('help_text_5'.tr,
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

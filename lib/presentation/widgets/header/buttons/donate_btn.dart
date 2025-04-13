import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/widgets/buttons/custom_appbar_button.dart';

class DonateBtn extends StatelessWidget {
  const DonateBtn({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomImageButton(
        onPressed: () {
          Get.toNamed('/donate');
        },
        normalImage: const AssetImage('assets/images/donate_normal.png'),
        pressedImage: const AssetImage('assets/images/donate_pressed.png'),
        disabledImage: const AssetImage('assets/images/donate_disabled.png'));
  }
}

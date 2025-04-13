import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/widgets/buttons/custom_appbar_button.dart';

class HelpBtn extends StatelessWidget {
  const HelpBtn({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomImageButton(
        onPressed: () {
          Get.toNamed('/help');
        },
        normalImage: const AssetImage('assets/images/help_normal.png'),
        pressedImage: const AssetImage('assets/images/help_pressed.png'),
        disabledImage: const AssetImage('assets/images/help_disabled.png'));
  }
}

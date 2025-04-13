import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/widgets/buttons/custom_appbar_button.dart';

class SettingsBtn extends StatelessWidget {
  const SettingsBtn({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomImageButton(
        onPressed: () {
          Get.toNamed('/settings');
        },
        normalImage: const AssetImage('assets/images/settings_normal.png'),
        pressedImage: const AssetImage('assets/images/settings_pressed.png'),
        disabledImage: const AssetImage('assets/images/settings_disabled.png'));
  }
}

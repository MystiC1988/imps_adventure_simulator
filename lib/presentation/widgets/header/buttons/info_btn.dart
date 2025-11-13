import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/widgets/buttons/custom_appbar_button.dart';

class InfoBtn extends StatelessWidget {
  const InfoBtn({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomImageButton(
        onPressed: () {
          Get.toNamed('/info');
        },
        normalImage: const AssetImage('assets/images/info_normal.png'),
        pressedImage: const AssetImage('assets/images/info_pressed.png'),
        disabledImage: const AssetImage('assets/images/info_disabled.png'));
  }
}

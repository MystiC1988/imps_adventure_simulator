import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/services/app_service.dart';
import 'package:imps_adventure_simulator/presentation/widgets/buttons/custom_appbar_button.dart';

class HomeBton extends StatelessWidget {
  const HomeBton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AppService>();
    return CustomImageButton(
        height: 55,
        width: 55,
        onPressed: () {
          if (Get.currentRoute != '/home') {
            Get.toNamed('/home');
            controller.enableHoneBtnAnimation();
          }
        },
        normalImage: const AssetImage('assets/images/home_normal.png'),
        pressedImage: const AssetImage('assets/images/home_pressed.png'),
        disabledImage: const AssetImage('assets/images/home_disabled.png'));
  }
}

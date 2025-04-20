import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/controllers/app_controller.dart';
import 'package:imps_adventure_simulator/presentation/widgets/header/colums/conter_colum.dart';
import 'package:imps_adventure_simulator/presentation/widgets/header/colums/left_colum.dart';
import 'package:imps_adventure_simulator/presentation/widgets/header/colums/right_colum.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AppController>();
    return SlideInDown(
      animate: controller.animateHeader.value,
      from: (controller.animateHeader.value) ? 100 : 0,
      duration: const Duration(milliseconds: 1000),
      onFinish: (arg) {
        controller.toggleAnimateHeader();
      },
      child: const SizedBox(
          height: 175,
          child: Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Image(
                  height: 170,
                  image: AssetImage('assets/images/header.png'),
                  fit: BoxFit.fill,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  LeftColumn(),
                  CenterColumn(),
                  RightColumn(),
                ],
              )
            ],
          )),
    );
  }
}

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/controllers/app_controller.dart';
import 'package:imps_adventure_simulator/presentation/widgets/header/buttons/home_btn.dart';

class CenterColumn extends StatelessWidget {
  const CenterColumn({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AppController>();
    return Column(children: [
      Expanded(
        child: Stack(
          children: [
            const Image(
              image: AssetImage('assets/images/logoih.png'),
              height: 125,
            ),
            Get.currentRoute == '/home'
                ? const Positioned(
                    bottom: 45,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Text('Version 2.0.1',
                          style: TextStyle(
                            fontFamily: 'poetsenone',
                            fontSize: 14,
                            color: Color.fromARGB(137, 255, 255, 255),
                          ),
                          textAlign: TextAlign.center),
                    ),
                  )
                : Positioned(
                    bottom: 0, // Posicionado desde abajo
                    left: 0,
                    right:
                        0, // Usando left y right con 0 para centrar horizontalmente
                    child: Center(
                        // Center para asegurar que esté centrado
                        child: (controller.animateHomeBtn.value)
                            ? ZoomIn(
                                onFinish: (arg) {
                                  controller.disableHoneBtnAnimation();
                                },
                                child: const HomeBton(),
                              )
                            : const HomeBton()),
                  ),
          ],
        ),
      ),
    ]);
  }
}

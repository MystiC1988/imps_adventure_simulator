import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/controllers/game_controller.dart';
import 'package:imps_adventure_simulator/presentation/widgets/containers/box_standard.dart';

class ProgressSimulationBlock extends StatelessWidget {
  const ProgressSimulationBlock({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final GameController gameController = Get.find<GameController>();
    return Pulse(
      infinite: true,
      to: 1.05,
      child: BoxStandard(
          title: "simulating_label".tr,
          body: [
            const CircularProgressIndicator(
              color: Color.fromARGB(255, 157, 19, 9),
            ),
            const SizedBox(height: 10),
            Obx(() => LinearProgressIndicator(
                  borderRadius: BorderRadius.circular(10),
                  color: const Color.fromARGB(255, 157, 19, 9),
                  minHeight: 10,
                  semanticsLabel: "Progress",
                  value: gameController.percent.value / 100,
                )),
            const SizedBox(height: 10),
            Obx(() => Text(
                "${gameController.completedSimulations.value} of ${gameController.simulations.value} ${"simulations".tr} (${gameController.percent.value}%)",
                style: const TextStyle(fontFamily: "poetsenone")))
          ],
          footer: const [],
          compactFooter: true),
    );
  }
}

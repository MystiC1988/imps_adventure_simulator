import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/models/image_with_label_item.dart';
import 'package:imps_adventure_simulator/presentation/controllers/game_controller.dart';
import 'package:imps_adventure_simulator/presentation/widgets/containers/box_standard.dart';
import 'package:imps_adventure_simulator/presentation/widgets/templates/results_row.dart';

class SimulationResultsBlock extends StatelessWidget {
  const SimulationResultsBlock({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final GameController gameController = Get.find<GameController>();
    return BoxStandard(
        title: "results".tr,
        body: [
          Text("average".tr, style: const TextStyle(fontFamily: "poetsenone")),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Image(
                  fit: BoxFit.cover,
                  image: AssetImage('assets/images/stars/star_30.png'),
                  width: 40),
              Obx(() => Text(gameController.starsAverage.toString(),
                  style:
                      const TextStyle(fontFamily: "poetsenone", fontSize: 20)))
            ],
          ),
          const SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: 100,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const Image(
                        image: AssetImage('assets/images/stars/star_16.png'),
                        width: 30),
                    Obx(() => Text(
                        "Min: ${(gameController.min.value > 99999) ? 0 : gameController.min.value}",
                        style: const TextStyle(
                            fontFamily: "poetsenone", fontSize: 14))),
                  ],
                ),
              ),
              SizedBox(
                width: 100,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Image(
                        image: AssetImage('assets/images/stars/star_16.png'),
                        width: 30),
                    Obx(() => Text("Max: ${gameController.max.value}",
                        style: const TextStyle(
                            fontFamily: "poetsenone", fontSize: 14))),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Image(
            image: AssetImage('assets/images/separator.png'),
          ),
          const SizedBox(height: 10),
          Text("probabilities".tr,
              style: const TextStyle(fontFamily: "poetsenone")),
          const SizedBox(height: 10),
          Obx(() => ResultsRow(items: _createResultList(gameController))),
        ],
        footer: const [],
        compactFooter: true);
  }

  List<ImageWithLabelItem> _createResultList(GameController gameController) {
    return [
      ImageWithLabelItem(
          leftImage: const AssetImage('assets/images/stars/star80.png'),
          leftLabel: '${gameController.min80Percent.toString()} %',
          rightImage: const AssetImage('assets/images/stars/star200.png'),
          rightLabel: '${gameController.min200Percent.toString()} %'),
      ImageWithLabelItem(
          leftImage: const AssetImage('assets/images/stars/star110.png'),
          leftLabel: '${gameController.min110Percent.toString()} %',
          rightImage: const AssetImage('assets/images/stars/star230.png'),
          rightLabel: '${gameController.min230Percent.toString()} %'),
      ImageWithLabelItem(
          leftImage: const AssetImage('assets/images/stars/star140.png'),
          leftLabel: '${gameController.min140Percent.toString()} %',
          rightImage: const AssetImage('assets/images/stars/star260.png'),
          rightLabel: '${gameController.min260Percent.toString()} %'),
      ImageWithLabelItem(
          leftImage: const AssetImage('assets/images/stars/star170.png'),
          leftLabel: '${gameController.min170Percent.toString()} %',
          rightImage: const AssetImage('assets/images/stars/star300.png'),
          rightLabel: '${gameController.min300Percent.toString()} %'),
    ];
  }
}

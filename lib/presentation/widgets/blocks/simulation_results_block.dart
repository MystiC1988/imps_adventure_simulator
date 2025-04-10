import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/models/image_with_label_item.dart';
import 'package:imps_adventure_simulator/presentation/widgets/containers/box_standard.dart';
import 'package:imps_adventure_simulator/presentation/widgets/templates/results_row.dart';

class SimulationResultsBlock extends StatelessWidget {
  const SimulationResultsBlock({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BoxStandard(
        title: "results".tr,
        body: [
          Text("average".tr, style: const TextStyle(fontFamily: "poetsenone")),
          const SizedBox(height: 10),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image(
                  fit: BoxFit.cover,
                  image: AssetImage('assets/images/stars/star_30.png'),
                  width: 40),
              Text("216",
                  style: TextStyle(fontFamily: "poetsenone", fontSize: 20)),
            ],
          ),
          const SizedBox(height: 5),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: 100,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Image(
                        image: AssetImage('assets/images/stars/star_16.png'),
                        width: 30),
                    Text("Min: 216",
                        style:
                            TextStyle(fontFamily: "poetsenone", fontSize: 14)),
                  ],
                ),
              ),
              SizedBox(
                width: 100,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Image(
                        image: AssetImage('assets/images/stars/star_16.png'),
                        width: 30),
                    Text("Max: 216",
                        style:
                            TextStyle(fontFamily: "poetsenone", fontSize: 14)),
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
          ResultsRow(items: _createResultList()),
        ],
        footer: const [],
        compactFooter: true);
  }

  List<ImageWithLabelItem> _createResultList() {
    return [
      ImageWithLabelItem(
          leftImage: const AssetImage('assets/images/stars/star80.png'),
          leftLabel: "21.6%",
          rightImage: const AssetImage('assets/images/stars/star200.png'),
          rightLabel: "21.6%"),
      ImageWithLabelItem(
          leftImage: const AssetImage('assets/images/stars/star110.png'),
          leftLabel: "21.6%",
          rightImage: const AssetImage('assets/images/stars/star230.png'),
          rightLabel: "21.6%"),
      ImageWithLabelItem(
          leftImage: const AssetImage('assets/images/stars/star140.png'),
          leftLabel: "21.6%",
          rightImage: const AssetImage('assets/images/stars/star260.png'),
          rightLabel: "21.6%"),
      ImageWithLabelItem(
          leftImage: const AssetImage('assets/images/stars/star170.png'),
          leftLabel: "21.6%",
          rightImage: const AssetImage('assets/images/stars/star300.png'),
          rightLabel: "21.6%"),
    ];
  }
}

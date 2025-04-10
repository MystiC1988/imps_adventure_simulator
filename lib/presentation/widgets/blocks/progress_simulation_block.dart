import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/widgets/containers/box_standard.dart';

class ProgressSimulationBlock extends StatelessWidget {
  const ProgressSimulationBlock({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BoxStandard(
        title: "simulating_label".tr,
        body: const [
          CircularProgressIndicator(),
          SizedBox(height: 10),
          LinearProgressIndicator(
            value: 0.01,
          ),
          SizedBox(height: 10),
          Text("1 of 100000", style: TextStyle(fontFamily: "poetsenone"))
        ],
        footer: const [],
        compactFooter: true);
  }
}

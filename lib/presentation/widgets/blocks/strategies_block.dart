import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/widgets/containers/box_cards.dart';

class StrategiesBlock extends StatelessWidget {
  const StrategiesBlock({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BoxCards(
      title: "strategies".tr,
      body: [
        Text("active_strategies".tr.toUpperCase(),
            style: const TextStyle(
              fontFamily: "poetsenone",
              color: Color.fromARGB(255, 120, 52, 28),
              fontSize: 18,
            )),
        const SizedBox(
          height: 10,
        ),
        Text("help_parameters_6".tr,
            style: const TextStyle(fontFamily: "poetsenone")),
        const SizedBox(
          height: 10,
        ),
        Text("strategy_not_in_19_hint".tr,
            textAlign: TextAlign.left,
            style: const TextStyle(fontFamily: "poetsenone")),
        const SizedBox(
          height: 10,
        ),
        Text("strategy_smart_lucky_card_help".tr,
            textAlign: TextAlign.left,
            style: const TextStyle(fontFamily: "poetsenone")),
        const SizedBox(
          height: 10,
        ),
        Text("strategy_karma_out_help".tr,
            textAlign: TextAlign.left,
            style: const TextStyle(fontFamily: "poetsenone")),
        const SizedBox(
          height: 10,
        ),
        Text("strategy_active_hint".tr,
            style: const TextStyle(
              fontFamily: "poetsenone",
              color: Color.fromARGB(255, 120, 52, 28),
            )),
        const SizedBox(
          height: 20,
        ),
        const Image(image: AssetImage('assets/images/separator.png')),
        const SizedBox(
          height: 10,
        ),
        Text("pass_strategies".tr.toUpperCase(),
            style: const TextStyle(
              fontFamily: "poetsenone",
              color: Color.fromARGB(255, 120, 52, 28),
              fontSize: 18,
            )),
        const SizedBox(
          height: 10,
        ),
        Text("pass_strategy_save_dice_hint".tr,
            textAlign: TextAlign.left,
            style: const TextStyle(fontFamily: "poetsenone")),
        const SizedBox(
          height: 10,
        ),
        Text("pass_strategy_end_get_dices_hint".tr,
            textAlign: TextAlign.left,
            style: const TextStyle(fontFamily: "poetsenone")),
        const SizedBox(
          height: 20,
        ),
      ],
      bodyPadding: 30,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/models/image_with_label_item.dart';
import 'package:imps_adventure_simulator/presentation/controllers/game_controller.dart';
import 'package:imps_adventure_simulator/presentation/widgets/containers/box_standard.dart';
import 'package:imps_adventure_simulator/presentation/widgets/templates/resources_row.dart';

class EstimatedResourcesBlock extends StatelessWidget {
  const EstimatedResourcesBlock({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BoxStandard(
        title: "resources".tr,
        body: [
          Text("resources_hint".tr,
              style: const TextStyle(fontFamily: "poetsenone")),
          const SizedBox(height: 15),
          const Image(image: AssetImage('assets/images/separator.png')),
          const SizedBox(height: 15),
          Obx(() => ResourcesRow(
                items: _createResultList(),
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                columnSeparation: 10,
                rowSeparation: 50,
                separtorSize: 11,
              )),
        ],
        footer: const [],
        compactFooter: true);
  }

  List<ImageWithLabelItem> _createResultList() {
    final GameController gameController = Get.find<GameController>();
    return [
      ImageWithLabelItem(
          leftImage: const AssetImage('assets/images/resources/res_spirit.png'),
          leftSeparator: "Spirit",
          leftLabel: gameController.spiritAverage.toString(),
          rightImage:
              const AssetImage('assets/images/resources/res_chaos_stone.png'),
          rightSeparator: "Chaos Stones",
          rightLabel: gameController.chaosStoneAverage.toString()),
      ImageWithLabelItem(
          leftImage:
              const AssetImage('assets/images/resources/res_magic_dut.png'),
          leftSeparator: "Magic Dust",
          leftLabel: gameController.magicDustAverage.toString(),
          rightImage:
              const AssetImage('assets/images/resources/res_star_shard_3.png'),
          rightSeparator: "3 Star Shards",
          rightLabel: gameController.shards3Average.toString()),
      ImageWithLabelItem(
          leftImage:
              const AssetImage('assets/images/resources/res_monster_souls.png'),
          leftSeparator: "Monster Souls",
          leftLabel: gameController.monsterSoulAverage.toString(),
          rightImage:
              const AssetImage('assets/images/resources/res_star_shard_4.png'),
          rightSeparator: "4 Star Shards",
          rightLabel: gameController.shards4Average.toString()),
      ImageWithLabelItem(
          leftImage: const AssetImage(
              'assets/images/resources/res_promotion_stone.png'),
          leftSeparator: "Promotion Stones",
          leftLabel: gameController.promotionStoneAverage.toString(),
          rightImage:
              const AssetImage('assets/images/resources/res_star_shard_5.png'),
          rightSeparator: "5 Star Shards",
          rightLabel: gameController.shards5Average.toString()),
    ];
  }
}

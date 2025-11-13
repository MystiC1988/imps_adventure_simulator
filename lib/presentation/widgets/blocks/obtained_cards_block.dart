import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/controllers/game_controller.dart';
import 'package:imps_adventure_simulator/presentation/widgets/containers/box_cards.dart';
import 'package:imps_adventure_simulator/presentation/widgets/templates/tarot_card.dart';

class ObtainedCardsBlock extends StatelessWidget {
  const ObtainedCardsBlock({
    super.key,
    showValues = true,
  });

  @override
  Widget build(BuildContext context) {
    GameController gameController = Get.find<GameController>();
    return Obx(() => BoxCards(
          title: "obtainedCards".tr,
          body: [
            Row(
              children: [
                Column(
                  children: [
                    TarotCard(
                        image: const AssetImage(
                            'assets/images/cards/card_lucky_icon.png'),
                        title: 'card_destiny_beacon_name'.tr,
                        description: 'card_destiny_beacon_desc'.tr),
                    Text(gameController.luckyCardCount.toString(),
                        style: const TextStyle(fontFamily: 'poetsenone')),
                  ],
                ),
                const Expanded(child: SizedBox(width: 5)),
                Column(
                  children: [
                    TarotCard(
                        image: const AssetImage(
                            'assets/images/cards/card_energy_icon.png'),
                        title: 'card_vigor_essence_name'.tr,
                        description: 'card_vigor_essence_desc'.tr),
                    Text(gameController.energyCardCount.toString(),
                        style: const TextStyle(fontFamily: 'poetsenone')),
                  ],
                ),
                const Expanded(child: SizedBox(width: 5)),
                Column(
                  children: [
                    TarotCard(
                        image: const AssetImage(
                            'assets/images/cards/card_cloud_icon.png'),
                        title: 'card_ethereal_veil_name'.tr,
                        description: 'card_ethereal_veil_desc'.tr),
                    Text(gameController.cloudCardCount.toString(),
                        style: const TextStyle(fontFamily: 'poetsenone')),
                  ],
                )
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Column(
                  children: [
                    TarotCard(
                        image: const AssetImage(
                            'assets/images/cards/card_power_icon.png'),
                        title: 'card_strength_rune_name'.tr,
                        description: 'card_strength_rune_desc'.tr),
                    Text(gameController.powerCardCount.toString(),
                        style: const TextStyle(fontFamily: 'poetsenone')),
                  ],
                ),
                const Expanded(child: SizedBox(width: 5)),
                Column(
                  children: [
                    TarotCard(
                        image: const AssetImage(
                            'assets/images/cards/card_rebirth_icon.png'),
                        title: 'card_renewal_token_name'.tr,
                        description: 'card_renewal_token_desc'.tr),
                    Text(gameController.rebirthCardCount.toString(),
                        style: const TextStyle(fontFamily: 'poetsenone')),
                  ],
                ),
                const Expanded(child: SizedBox(width: 5)),
                Column(
                  children: [
                    TarotCard(
                        image: const AssetImage(
                            'assets/images/cards/card_trick_icon.png'),
                        title: 'card_deception_token_name'.tr,
                        description: 'card_deception_token_desc'.tr),
                    Text(gameController.trickCardCount.toString(),
                        style: const TextStyle(fontFamily: 'poetsenone')),
                  ],
                )
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Column(
                  children: [
                    TarotCard(
                        image: const AssetImage(
                            'assets/images/cards/card_copycat_icon.png'),
                        title: 'card_echo_mirror_name'.tr,
                        description: 'card_echo_mirror_desc'.tr),
                    Text(gameController.copyCatCardCount.toString(),
                        style: const TextStyle(fontFamily: 'poetsenone')),
                  ],
                ),
                const Expanded(child: SizedBox(width: 5)),
                Column(
                  children: [
                    TarotCard(
                        image: const AssetImage(
                            'assets/images/cards/card_mushroom_icon.png'),
                        title: 'card_growth_catalyst_name'.tr,
                        description: 'card_growth_catalyst_desc'.tr),
                    Text(gameController.mushroomCardCount.toString(),
                        style: const TextStyle(fontFamily: 'poetsenone')),
                  ],
                ),
                const Expanded(child: SizedBox(width: 5)),
                Column(
                  children: [
                    TarotCard(
                        image: const AssetImage(
                            'assets/images/cards/card_blight_icon.png'),
                        title: 'card_hex_curse_name'.tr,
                        description: 'card_hex_curse_desc'.tr),
                    Text(gameController.blightCardCount.toString(),
                        style: const TextStyle(fontFamily: 'poetsenone')),
                  ],
                )
              ],
            )
          ],
        ));
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/models/enums/e_tarot_effect_type.dart';
import 'package:imps_adventure_simulator/presentation/controllers/game_controller.dart';
import 'package:imps_adventure_simulator/presentation/widgets/containers/box_cards.dart';
import 'package:imps_adventure_simulator/presentation/widgets/templates/tarot_card.dart';

class ObtainedCardsBlock extends StatelessWidget {
  const ObtainedCardsBlock({
    super.key,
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
                    const TarotCard(
                        image: AssetImage(
                            'assets/images/cards/card_lucky_icon.png'),
                        title: 'Lucky Card',
                        description:
                            'lorem ipsum dolor sit amet, consectetur adipiscing elit'),
                    Text(gameController.luckyCardCount.toString(),
                        style: const TextStyle(fontFamily: 'poetsenone')),
                  ],
                ),
                const Expanded(child: SizedBox(width: 5)),
                Column(
                  children: [
                    const TarotCard(
                        image: AssetImage(
                            'assets/images/cards/card_energy_icon.png'),
                        title: 'Energy Card',
                        description:
                            'lorem ipsum dolor sit amet, consectetur adipiscing elit'),
                    Text(gameController.energyCardCount.toString(),
                        style: const TextStyle(fontFamily: 'poetsenone')),
                  ],
                ),
                const Expanded(child: SizedBox(width: 5)),
                Column(
                  children: [
                    const TarotCard(
                        image: AssetImage(
                            'assets/images/cards/card_cloud_icon.png'),
                        title: 'Cloud Card',
                        description:
                            'lorem ipsum dolor sit amet, consectetur adipiscing elit'),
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
                    const TarotCard(
                        image: AssetImage(
                            'assets/images/cards/card_power_icon.png'),
                        title: 'Power Card',
                        description:
                            'lorem ipsum dolor sit amet, consectetur adipiscing elit'),
                    Text(gameController.powerCardCount.toString(),
                        style: const TextStyle(fontFamily: 'poetsenone')),
                  ],
                ),
                const Expanded(child: SizedBox(width: 5)),
                Column(
                  children: [
                    const TarotCard(
                        image: AssetImage(
                            'assets/images/cards/card_rebirth_icon.png'),
                        title: 'Rebirth Card',
                        description:
                            'lorem ipsum dolor sit amet, consectetur adipiscing elit'),
                    Text(gameController.rebirthCardCount.toString(),
                        style: const TextStyle(fontFamily: 'poetsenone')),
                  ],
                ),
                const Expanded(child: SizedBox(width: 5)),
                Column(
                  children: [
                    const TarotCard(
                        image: AssetImage(
                            'assets/images/cards/card_trick_icon.png'),
                        title: 'Trick Card',
                        description:
                            'lorem ipsum dolor sit amet, consectetur adipiscing elit'),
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
                    const TarotCard(
                        image: AssetImage(
                            'assets/images/cards/card_copycat_icon.png'),
                        title: 'Copycat Card',
                        description:
                            'lorem ipsum dolor sit amet, consectetur adipiscing elit'),
                    Text(gameController.copyCatCardCount.toString(),
                        style: const TextStyle(fontFamily: 'poetsenone')),
                  ],
                ),
                const Expanded(child: SizedBox(width: 5)),
                Column(
                  children: [
                    const TarotCard(
                        image: AssetImage(
                            'assets/images/cards/card_mushroom_icon.png'),
                        title: 'Mushroom Card',
                        description:
                            'lorem ipsum dolor sit amet, consectetur adipiscing elit'),
                    Text(gameController.mushroomCardCount.toString(),
                        style: const TextStyle(fontFamily: 'poetsenone')),
                  ],
                ),
                const Expanded(child: SizedBox(width: 5)),
                Column(
                  children: [
                    const TarotCard(
                        image: AssetImage(
                            'assets/images/cards/card_blight_icon.png'),
                        title: 'Blight Card',
                        description:
                            'lorem ipsum dolor sit amet, consectetur adipiscing elit'),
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

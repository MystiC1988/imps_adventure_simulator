import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/widgets/containers/box_cards.dart';
import 'package:imps_adventure_simulator/presentation/widgets/templates/tarot_card.dart';

class ObtainedCardsBlock extends StatelessWidget {
  const ObtainedCardsBlock({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BoxCards(
      title: "obtainedCards".tr,
      body: const [
        Row(
          children: [
            Column(
              children: [
                TarotCard(
                    image:
                        AssetImage('assets/images/cards/card_lucky_icon.png'),
                    title: 'Lucky Card',
                    description:
                        'lorem ipsum dolor sit amet, consectetur adipiscing elit'),
                Text('0', style: TextStyle(fontFamily: 'poetsenone')),
              ],
            ),
            Expanded(child: SizedBox(width: 5)),
            Column(
              children: [
                TarotCard(
                    image:
                        AssetImage('assets/images/cards/card_energy_icon.png'),
                    title: 'Energy Card',
                    description:
                        'lorem ipsum dolor sit amet, consectetur adipiscing elit'),
                Text('0', style: TextStyle(fontFamily: 'poetsenone')),
              ],
            ),
            Expanded(child: SizedBox(width: 5)),
            Column(
              children: [
                TarotCard(
                    image:
                        AssetImage('assets/images/cards/card_cloud_icon.png'),
                    title: 'Cloud Card',
                    description:
                        'lorem ipsum dolor sit amet, consectetur adipiscing elit'),
                Text('0', style: TextStyle(fontFamily: 'poetsenone')),
              ],
            )
          ],
        ),
        SizedBox(height: 10),
        Row(
          children: [
            Column(
              children: [
                TarotCard(
                    image:
                        AssetImage('assets/images/cards/card_power_icon.png'),
                    title: 'Power Card',
                    description:
                        'lorem ipsum dolor sit amet, consectetur adipiscing elit'),
                Text('0', style: TextStyle(fontFamily: 'poetsenone')),
              ],
            ),
            Expanded(child: SizedBox(width: 5)),
            Column(
              children: [
                TarotCard(
                    image:
                        AssetImage('assets/images/cards/card_rebirth_icon.png'),
                    title: 'Rebirth Card',
                    description:
                        'lorem ipsum dolor sit amet, consectetur adipiscing elit'),
                Text('0', style: TextStyle(fontFamily: 'poetsenone')),
              ],
            ),
            Expanded(child: SizedBox(width: 5)),
            Column(
              children: [
                TarotCard(
                    image:
                        AssetImage('assets/images/cards/card_trick_icon.png'),
                    title: 'Trick Card',
                    description:
                        'lorem ipsum dolor sit amet, consectetur adipiscing elit'),
                Text('0', style: TextStyle(fontFamily: 'poetsenone')),
              ],
            )
          ],
        ),
        SizedBox(height: 10),
        Row(
          children: [
            Column(
              children: [
                TarotCard(
                    image:
                        AssetImage('assets/images/cards/card_copycat_icon.png'),
                    title: 'Copycat Card',
                    description:
                        'lorem ipsum dolor sit amet, consectetur adipiscing elit'),
                Text('0', style: TextStyle(fontFamily: 'poetsenone')),
              ],
            ),
            Expanded(child: SizedBox(width: 5)),
            Column(
              children: [
                TarotCard(
                    image: AssetImage(
                        'assets/images/cards/card_mushroom_icon.png'),
                    title: 'Mushroom Card',
                    description:
                        'lorem ipsum dolor sit amet, consectetur adipiscing elit'),
                Text('0', style: TextStyle(fontFamily: 'poetsenone')),
              ],
            ),
            Expanded(child: SizedBox(width: 5)),
            Column(
              children: [
                TarotCard(
                    image:
                        AssetImage('assets/images/cards/card_blight_icon.png'),
                    title: 'Blight Card',
                    description:
                        'lorem ipsum dolor sit amet, consectetur adipiscing elit'),
                Text('0', style: TextStyle(fontFamily: 'poetsenone')),
              ],
            )
          ],
        )
      ],
    );
  }
}

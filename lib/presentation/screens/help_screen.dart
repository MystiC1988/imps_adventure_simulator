import 'package:flutter/material.dart';
import 'package:imps_adventure_simulator/presentation/screens/main_app.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/footer_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/help_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/obtained_cards_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/strategies_block.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainApp(
        child: Column(
      children: [
        HelpBlock(),
        SizedBox(height: 20),
        ObtainedCardsBlock(
          showValues: false,
        ),
        SizedBox(height: 20),
        StrategiesBlock(),
        SizedBox(height: 20),
        FooterBlock(),
      ],
    ));
  }
}

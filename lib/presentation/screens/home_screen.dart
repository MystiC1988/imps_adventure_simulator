import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:imps_adventure_simulator/presentation/screens/main_app.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/footer_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/help_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/information_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/obtained_cards_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/progress_simulation_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/settings_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/simulation_parameters_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/simulation_results_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/stimated_resources_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/strategies_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/buttons/custom_text_button.dart';
import 'package:imps_adventure_simulator/presentation/widgets/containers/box_kiosk.dart';
import 'package:rive/rive.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return MainApp(
      child: Padding(
        padding: const EdgeInsets.only(top: 82),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
              padding: const EdgeInsets.only(top: 160, left: 20, right: 20),
              child: FadeInUp(
                duration: const Duration(milliseconds: 1000),
                child: Column(
                  children: [
                    const SimulationParametersBlock(),
                    const SizedBox(height: 20),
                    const InformationBlock(),
                    const SizedBox(height: 20),
                    const ProgressSimulationBlock(),
                    const SizedBox(height: 20),
                    const SimulationResultsBlock(),
                    const SizedBox(height: 20),
                    const EstimatedResourcesBlock(),
                    const SizedBox(height: 20),
                    const ObtainedCardsBlock(),
                    const SizedBox(height: 20),
                    const HelpBlock(),
                    const SizedBox(height: 20),
                    const StrategiesBlock(),
                    const SizedBox(height: 20),
                    const SettingsBlock(),
                    const SizedBox(height: 20),
                    BoxKiosk(title: "Donations Here!", bodyPadding: 30, body: [
                      Text(
                        'giftcard_hint'.tr,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontFamily: 'poetsenone',
                          color: Color.fromARGB(255, 255, 176, 41),
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 20),
                      CustomTextButton(
                          onPressed: () {},
                          width: 250,
                          text: "hestingames@gmail.com")
                    ]),
                    const FooterBlock(),
                  ],
                ),
              )),
        ),
      ),
    );
  }
}

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/controllers/app_controller.dart';
import 'package:imps_adventure_simulator/presentation/controllers/game_controller.dart';
import 'package:imps_adventure_simulator/presentation/screens/main_app.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/footer_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/information_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/obtained_cards_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/progress_simulation_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/simulation_parameters_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/simulation_results_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/estimated_resources_block.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    GameController gameController = Get.find<GameController>();
    AppController appController = Get.find<AppController>();

    return MainApp(
        child: Obx(() => Column(
              children: [
                const SimulationParametersBlock(),
                const SizedBox(height: 20),
                appController.showInformation.value
                    ? const InformationBlock()
                    : const SizedBox(),
                appController.showInformation.value
                    ? const SizedBox(height: 20)
                    : const SizedBox(),
                gameController.isSimulating.value
                    ? ZoomIn(child: const ProgressSimulationBlock())
                    : const SizedBox(),
                gameController.isSimulating.value
                    ? const SizedBox(height: 20)
                    : const SizedBox(),
                appController.showResults.value
                    ? ZoomIn(child: const SimulationResultsBlock())
                    : const SizedBox(),
                appController.showResults.value
                    ? const SizedBox(height: 20)
                    : const SizedBox(),
                appController.showResults.value
                    ? const EstimatedResourcesBlock()
                    : const SizedBox(),
                appController.showResults.value
                    ? const SizedBox(height: 20)
                    : const SizedBox(),
                appController.showResults.value
                    ? const ObtainedCardsBlock()
                    : const SizedBox(),
                appController.showResults.value
                    ? const SizedBox(height: 20)
                    : const SizedBox(),
                const FooterBlock(),
              ],
            )));
  }
}

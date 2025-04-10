import 'package:flutter/material.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/help_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/information_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/obtained_cards_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/progress_simulation_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/settings_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/simulation_parameters_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/simulation_results_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/stimated_resources_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/strategies_block.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(top: 82),
      child: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        child: Padding(
            padding: EdgeInsets.only(top: 160, left: 20, right: 20),
            child: Column(
              children: [
                SimulationParametersBlock(),
                SizedBox(height: 20),
                InformationBlock(),
                SizedBox(height: 20),
                ProgressSimulationBlock(),
                SizedBox(height: 20),
                SimulationResultsBlock(),
                SizedBox(height: 20),
                EstimatedResourcesBlock(),
                SizedBox(height: 20),
                ObtainedCardsBlock(),
                HelpBlock(),
                SizedBox(height: 20),
                StrategiesBlock(),
                SizedBox(height: 20),
                SettingsBlock(),
                SizedBox(height: 40)
              ],
            )),
      ),
    );
  }
}

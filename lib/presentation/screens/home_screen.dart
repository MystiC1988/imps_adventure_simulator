import 'package:flutter/material.dart';
import 'package:imps_adventure_simulator/presentation/widgets/simulation_parameters_block.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 100),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Padding(
            padding: const EdgeInsets.only(top: 180, left: 20, right: 20),
            child: Column(
              children: [
                const SimulationParametersBlock(),
                Container(
                  width: double.infinity,
                  height: 310,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage('assets/images/container_2.png'),
                        fit: BoxFit.cover),
                  ),
                  child: const Placeholder(),
                ),
              ],
            )),
      ),
    );
  }
}

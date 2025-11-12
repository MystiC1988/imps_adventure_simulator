import 'package:flutter/material.dart';
import 'package:imps_adventure_simulator/presentation/screens/main_app.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/footer_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/info_block.dart';

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainApp(
        child: Column(
      children: [
        InfoBlock(),
        SizedBox(height: 20),
        FooterBlock(),
      ],
    ));
  }
}

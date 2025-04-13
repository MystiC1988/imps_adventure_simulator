import 'package:flutter/material.dart';
import 'package:imps_adventure_simulator/presentation/screens/main_app.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/collaborate_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/donate_coffe_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/donate_info_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/footer_block.dart';

class DonateScreen extends StatelessWidget {
  const DonateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainApp(
        child: Column(
      children: [
        DonateInfoBlock(),
        SizedBox(height: 20),
        DonateCoffeBlock(),
        SizedBox(height: 20),
        CollaborateBlock(),
        SizedBox(height: 20),
        FooterBlock(),
      ],
    ));
  }
}

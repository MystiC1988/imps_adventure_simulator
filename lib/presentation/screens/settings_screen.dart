import 'package:flutter/material.dart';
import 'package:imps_adventure_simulator/presentation/screens/main_app.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/footer_block.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/settings_block.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MainApp(
      child: Column(
        children: [
          const SettingsBlock(),
          const SizedBox(height: 10),
          const FooterBlock(),
        ],
      ),
    );
  }
}

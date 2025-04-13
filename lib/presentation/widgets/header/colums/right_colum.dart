import 'package:flutter/material.dart';
import 'package:imps_adventure_simulator/presentation/widgets/header/buttons/help_btn.dart';
import 'package:imps_adventure_simulator/presentation/widgets/header/buttons/settings_btn.dart';

class RightColumn extends StatelessWidget {
  const RightColumn({super.key});

  @override
  Widget build(BuildContext context) {
    return const Expanded(
      child: Padding(
        padding: EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SettingsBtn(),
            SizedBox(height: 5),
            HelpBtn(),
            SizedBox(height: 5),
          ],
        ),
      ),
    );
  }
}

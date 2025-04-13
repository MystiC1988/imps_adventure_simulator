import 'package:flutter/material.dart';
import 'package:imps_adventure_simulator/presentation/widgets/header/buttons/donate_btn.dart';
import 'package:imps_adventure_simulator/presentation/widgets/header/buttons/share_btn.dart';

class LeftColumn extends StatelessWidget {
  const LeftColumn({super.key});

  @override
  Widget build(BuildContext context) {
    return const Expanded(
      child: Padding(
        padding: EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DonateBtn(),
            SizedBox(height: 5),
            ShareBtn(),
            SizedBox(height: 5),
          ],
        ),
      ),
    );
  }
}

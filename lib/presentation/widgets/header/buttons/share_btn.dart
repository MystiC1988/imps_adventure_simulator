import 'package:flutter/material.dart';
import 'package:imps_adventure_simulator/presentation/widgets/buttons/custom_appbar_button.dart';

class ShareBtn extends StatelessWidget {
  const ShareBtn({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomImageButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Function Not implemented yet'),
              duration: Duration(seconds: 2),
            ),
          );
        },
        normalImage: const AssetImage('assets/images/share_normal.png'),
        pressedImage: const AssetImage('assets/images/share_pressed.png'),
        disabledImage: const AssetImage('assets/images/share_disabled.png'));
  }
}

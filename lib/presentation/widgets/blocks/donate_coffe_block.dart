import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/widgets/buttons/custom_text_button.dart';
import 'package:imps_adventure_simulator/presentation/widgets/containers/box_kiosk.dart';
import 'package:purchases_ui_flutter/purchases_ui_flutter.dart';

class DonateCoffeBlock extends StatelessWidget {
  const DonateCoffeBlock({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BoxKiosk(
        title: "coffe_here".tr,
        bodyPadding: 30,
        height: 330,
        body: [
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
              onPressed: () async {
                final PaywallResult result =
                    await RevenueCatUI.presentPaywall(displayCloseButton: true);
                if (result == PaywallResult.purchased) {
                  // Handle successful purchase
                  print("Coffee purchased successfully");
                }
                if (result == PaywallResult.error) {
                  // Handle error
                  print("Error purchasing coffee");
                }
                if (result == PaywallResult.cancelled) {
                  // Handle cancellation
                  print("Coffee purchase cancelled");
                }
              },
              width: 150,
              text: "buy_coffee".tr)
        ]);
  }
}

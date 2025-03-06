import 'package:flutter/material.dart';
import 'package:imps_adventure_simulator/presentation/widgets/buttons/custom_appbar_button.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
        height: 200,
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Image(
                image: AssetImage('assets/images/header.png'),
                fit: BoxFit.cover,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _LeftColumn(),
                _CenterColumn(),
                _RightColumn(),
              ],
            )
          ],
        ));
  }
}

class _LeftColumn extends StatelessWidget {
  const _LeftColumn();

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomImageButton(
                onPressed: () {},
                normalImage:
                    const AssetImage('assets/images/donate_normal.png'),
                pressedImage:
                    const AssetImage('assets/images/donate_pressed.png'),
                disabledImage:
                    const AssetImage('assets/images/donate_disabled.png'))
          ],
        ),
      ),
    );
  }
}

class _RightColumn extends StatelessWidget {
  const _RightColumn();

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            CustomImageButton(
                onPressed: () {},
                normalImage:
                    const AssetImage('assets/images/settings_normal.png'),
                pressedImage:
                    const AssetImage('assets/images/settings_pressed.png'),
                disabledImage:
                    const AssetImage('assets/images/settings_disabled.png')),
            CustomImageButton(
                onPressed: () {},
                normalImage: const AssetImage('assets/images/help_normal.png'),
                pressedImage:
                    const AssetImage('assets/images/help_pressed.png'),
                disabledImage:
                    const AssetImage('assets/images/help_disabled.png')),
            CustomImageButton(
                onPressed: () {},
                normalImage: const AssetImage('assets/images/share_normal.png'),
                pressedImage:
                    const AssetImage('assets/images/share_pressed.png'),
                disabledImage:
                    const AssetImage('assets/images/share_disabled.png'))
          ],
        ),
      ),
    );
  }
}

class _CenterColumn extends StatelessWidget {
  const _CenterColumn();

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Expanded(
        child: Stack(
          children: [
            const Image(
              image: AssetImage('assets/images/logoih.png'),
              height: 150,
            ),
            Positioned(
              bottom: 0, // Posicionado desde abajo
              left: 0,
              right:
                  0, // Usando left y right con 0 para centrar horizontalmente
              child: Center(
                // Center para asegurar que esté centrado
                child: CustomImageButton(
                    height: 60,
                    width: 60,
                    onPressed: () {},
                    normalImage:
                        const AssetImage('assets/images/home_normal.png'),
                    pressedImage:
                        const AssetImage('assets/images/home_pressed.png'),
                    disabledImage:
                        const AssetImage('assets/images/home_disabled.png')),
              ),
            ),
          ],
        ),
      ),
    ]);
  }
}

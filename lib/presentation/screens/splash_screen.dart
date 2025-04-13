import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:rive/rive.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xff301410),
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: const Color(0xFF301410),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: SizedBox(
                  height: 200,
                  child: Stack(children: [
                    const SizedBox(
                      height:
                          180, // Ajusta este valor según el tamaño que necesites
                      child: RiveAnimation.asset(
                        'assets/animations/firma_brown.riv',
                        fit: BoxFit
                            .contain, // 'contain' suele funcionar mejor que 'cover' para animaciones Rive
                        alignment: Alignment.center,
                      ),
                    ),
                    Positioned(
                      bottom: 10,
                      right: 0,
                      child: ZoomIn(
                        onFinish: (arg) {
                          Future.delayed(const Duration(milliseconds: 500), () {
                            if (Get.context != null && Get.context!.mounted) {
                              Get.offNamed('/home');
                            }
                          });
                        },
                        curve: Curves.easeOutBack,
                        delay: const Duration(milliseconds: 1500),
                        duration: const Duration(milliseconds: 1500),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'Software Engineer',
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                fontFamily: 'poetsenone',
                                fontSize: 25,
                                color: Color.fromARGB(255, 255, 255, 255),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  ]),
                ),
              ),
            ], // Empty column ready for content
          ),
        ),
      ),
    );
  }
}

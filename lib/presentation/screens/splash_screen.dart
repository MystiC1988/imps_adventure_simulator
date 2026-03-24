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

    Future.delayed(const Duration(milliseconds: 3000), () {
      if (Get.context != null && Get.context!.mounted) {
        Get.offNamed('/home');
      }
    });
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
                  child: SizedBox(
                    height:
                        180, // Ajusta este valor según el tamaño que necesites
                    child: RiveAnimation.asset(
                      'assets/animations/brown_signature.riv',
                      fit: BoxFit.contain,
                      alignment: Alignment.center,
                    ),
                  ),
                ),
              ),
            ], // Empty column ready for content
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/controllers/config_controller.dart';
import 'package:imps_adventure_simulator/presentation/controllers/game_controller.dart';
import 'package:imps_adventure_simulator/presentation/controllers/parameters_controller.dart';
import 'package:imps_adventure_simulator/presentation/screens/donate_screen.dart';
import 'package:imps_adventure_simulator/presentation/screens/help_screen.dart';
import 'package:imps_adventure_simulator/presentation/screens/home_screen.dart';
import 'package:imps_adventure_simulator/presentation/screens/settings_screen.dart';
import 'package:imps_adventure_simulator/presentation/screens/splash_screen.dart';
import 'package:imps_adventure_simulator/presentation/controllers/app_controller.dart';
import 'package:imps_adventure_simulator/translations/translations.dart';

void main() {
  Get.put(AppController());
  Get.put(ConfigController());
  Get.put(GameController());
  Get.put(ParametersController());
  runApp(const ImpsSimulatorApp());
}

class ImpsSimulatorApp extends StatelessWidget {
  const ImpsSimulatorApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      translations: Messages(),
      locale: Get.deviceLocale,
      fallbackLocale: const Locale('en', 'US'),
      defaultTransition: Transition.fadeIn,
      title: 'Imps Adventure Simulator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/splash',
      getPages: [
        GetPage(
          name: '/splash',
          page: () => const SplashScreen(),
        ),
        GetPage(
          name: '/home',
          transition: Transition.fadeIn,
          transitionDuration: const Duration(milliseconds: 800),
          page: () => const HomeScreen(),
        ),
        GetPage(
          name: '/settings',
          transition: Transition.fadeIn,
          transitionDuration: const Duration(milliseconds: 500),
          page: () => const SettingsScreen(),
        ),
        GetPage(
          name: '/help',
          transition: Transition.fadeIn,
          transitionDuration: const Duration(milliseconds: 500),
          page: () => const HelpScreen(),
        ),
        GetPage(
          name: '/donate',
          transition: Transition.fadeIn,
          transitionDuration: const Duration(milliseconds: 500),
          page: () => const DonateScreen(),
        ),
      ],
    );
  }
}

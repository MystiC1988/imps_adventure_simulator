import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:imps_adventure_simulator/presentation/screens/home_screen.dart';
import 'package:imps_adventure_simulator/presentation/screens/main_app.dart';
import 'package:imps_adventure_simulator/presentation/screens/splash_screen.dart';
import 'package:imps_adventure_simulator/translations/translations.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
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
          transitionDuration: const Duration(milliseconds: 1000),
          page: () => const HomeScreen(),
        ),
      ],
    );
  }
}

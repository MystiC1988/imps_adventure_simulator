import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import 'package:imps_adventure_simulator/presentation/screens/donate_screen.dart';
import 'package:imps_adventure_simulator/presentation/screens/help_screen.dart';
import 'package:imps_adventure_simulator/presentation/screens/home_screen.dart';
import 'package:imps_adventure_simulator/presentation/screens/info_screen.dart';
import 'package:imps_adventure_simulator/presentation/screens/settings_screen.dart';
import 'package:imps_adventure_simulator/presentation/screens/splash_screen.dart';

class GetxRoutes {
  static getRoutes() {
    return [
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
        name: '/info',
        transition: Transition.fadeIn,
        transitionDuration: const Duration(milliseconds: 500),
        page: () => const InfoScreen(),
      ),
      GetPage(
        name: '/donate',
        transition: Transition.fadeIn,
        transitionDuration: const Duration(milliseconds: 500),
        page: () => const DonateScreen(),
      ),
    ];
  }
}

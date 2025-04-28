import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/getx_routes.dart';
import 'package:imps_adventure_simulator/presentation/controllers/config_controller.dart';
import 'package:imps_adventure_simulator/presentation/controllers/game_controller.dart';
import 'package:imps_adventure_simulator/presentation/controllers/parameters_controller.dart';
import 'package:imps_adventure_simulator/presentation/controllers/app_controller.dart';
import 'package:imps_adventure_simulator/revenuecat/revenuecat_service.dart';
import 'package:imps_adventure_simulator/translations/translations.dart';

void main() async {
  await dotenv.load();
  await configurePortraitModeOnly();
  await RevenueCatService.init();
  configureGeXControllers();

  runApp(const ImpsSimulatorApp());
}

void configureGeXControllers() {
  Get.put(AppController());
  Get.put(ConfigController());
  Get.put(GameController());
  Get.put(ParametersController());
}

Future<void> configurePortraitModeOnly() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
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
      getPages: GetxRoutes.getRoutes(),
    );
  }
}

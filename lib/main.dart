import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:imps_adventure_simulator/presentation/screens/home_screen.dart';
import 'package:imps_adventure_simulator/presentation/widgets/header/app_header.dart';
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
        translations: Messages(), // Tus traducciones
        locale: Get.deviceLocale, // Idioma del dispositivo
        fallbackLocale: const Locale('en', 'US'), //
        title: 'Imps Adventure Simulator',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: Scaffold(
          resizeToAvoidBottomInset: false,
          extendBodyBehindAppBar: true,
          appBar: const PreferredSize(
              preferredSize: Size.fromHeight(185),
              child: SafeArea(child: AppHeader())),
          body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('assets/images/bg.jpg'), fit: BoxFit.cover),
            ),
            child: const HomeScreen(),
          ),
        ));
  }
}

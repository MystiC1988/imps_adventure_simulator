import 'package:flutter/material.dart';
import 'package:imps_adventure_simulator/presentation/screens/home_screen.dart';
import 'package:imps_adventure_simulator/presentation/widgets/header/app_header.dart';

class MainApp extends StatelessWidget {
  final Widget child;
  const MainApp({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      extendBodyBehindAppBar: true,
      extendBody: true,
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
          child: child),
    );
  }
}

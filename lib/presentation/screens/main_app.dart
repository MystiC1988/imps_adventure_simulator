import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:imps_adventure_simulator/presentation/widgets/header/app_header.dart';

class MainApp extends StatelessWidget {
  final Widget child;
  const MainApp({super.key, required this.child});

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
          child: Padding(
            padding: const EdgeInsets.only(top: 82),
            child: _ContentScrollView(child: child),
          )),
    );
  }
}

class _ContentScrollView extends StatelessWidget {
  const _ContentScrollView({
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Padding(
            padding: const EdgeInsets.only(top: 160, left: 20, right: 20),
            child: FadeInUp(
              duration: const Duration(milliseconds: 1000),
              child: child,
            )));
  }
}

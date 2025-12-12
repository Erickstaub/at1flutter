import 'package:flutter/material.dart';
import 'package:rive/rive.dart' as rive;

class Splash extends StatefulWidget {
  const Splash({super.key});
  @override
  State<Splash> createState() => _Splash();
}

class _Splash extends State<Splash> {
  late rive.File file;
  late rive.RiveWidgetController controller;
  bool isInitialized = false;

  @override
  void initState() {
    super.initState();
    initRive();
  }

  void initRive() async {
    file = (await rive.File.asset(
      "assets/vehicles.riv",
      riveFactory: rive.Factory.rive,
    ))!;
    controller = rive.RiveWidgetController(file);
    setState(() => isInitialized = true);
  }

  @override
  void dispose() {
    file.dispose();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!isInitialized) {
      return const Center(child: CircularProgressIndicator());
    }
    return rive.RiveWidget(controller: controller, fit: rive.Fit.cover);
  }
}

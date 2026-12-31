import "package:flutter/material.dart";

class LightTracker extends StatefulWidget {
  const LightTracker({super.key});

  @override
  State<LightTracker> createState() =>
    _LightTrackerState();
}

class _LightTrackerState extends State<LightTracker> with TickerProviderStateMixin {
  late AnimationController controller;
  bool determinate = false;

  @override
  void initState() {
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..addListener(() {
      setState(() {});
    });
  controller.repeat(reverse: true);
  super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CircularProgressIndicator(
      value: controller.value,
      semanticsLabel: "Daylight Minutes Tracker",
    );
  }
}
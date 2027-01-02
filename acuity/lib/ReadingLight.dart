import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:screen_brightness/screen_brightness.dart";
import "package:torch_light/torch_light.dart";

Future<void> showReadingLight(BuildContext context) {
  HapticFeedback.lightImpact();
  return showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: "Close reading light overlay",
    barrierColor: const Color(0x661C1F22),
    transitionDuration: const Duration(milliseconds: 280),
    pageBuilder: (context, animation, secondaryAnimation) {
      return const ReadingLight();
    },
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, -1),
          end: Offset.zero,
        ).animate(curved),
        child: child,
      );
    },
  );
}

class ReadingLight extends StatefulWidget {
  const ReadingLight({super.key});

  @override
  State<ReadingLight> createState() => _ReadingLightState();
}

class _ReadingLightState extends State<ReadingLight> {
  bool _lightOn = false;
  bool _flashOn = false;

  Future<void> _toggleReadingLight() async {
    try {
      if (_lightOn) {
        await ScreenBrightness.instance.resetApplicationScreenBrightness();
      } else {
        await ScreenBrightness.instance.setApplicationScreenBrightness(1.0);
      }
      setState(() => _lightOn = !_lightOn);
    } catch (e) {
      debugPrint("Could not change brightness: $e");
    }
  }

  Future<void> _toggleFlashlight() async{
    try {
      final isAvailable = await TorchLight.isTorchAvailable();
      if (!isAvailable) {
        debugPrint("No flashlight available on this device.");
        return;
      }
      if (_flashOn) {
        await TorchLight.disableTorch();
      } else {
        await TorchLight.enableTorch();
      }
      if (mounted) setState(() => _flashOn = !_flashOn);
  } catch(e) {
    debugPrint("Could not toggle device flashlight: $e");
    }
  }

  @override
  void dispose() {
    if (_lightOn) {
      ScreenBrightness.instance.resetApplicationScreenBrightness().catchError((e) => debugPrint("COuld not reset brightness: $e"));
    }

    if (_flashOn) {
      TorchLight.disableTorch().catchError((e) => debugPrint("COuld not turn off flashlight: $e"));
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = _lightOn || _flashOn ? const Color(0xFFFFFDF7) : const Color(0xFFF6F5F0);

    return Align(
      alignment: Alignment.topCenter,
      child: Material(
        color: bgColor,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(28)),
        child: GestureDetector(
          onVerticalDragEnd: (details) {
            if ((details.primaryVelocity ?? 0) < -300) {
              Navigator.of(context).pop();
            }
          },
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Reading Light",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1C1F22),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Replace with actual lux reading values
                  const Text(
                    "_ lux",
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1C1F22),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Move closer to a window or desk lamp",
                    style: TextStyle(color: Color(0xFF1C1F22)),
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: _toggleReadingLight,
                    icon: Icon(
                      _lightOn ? Icons.light_mode : Icons.light_mode_outlined,
                    ), 
                    label: Text(
                      _lightOn ? "Turn off screen light" : "Use screen as light", 
                    ),
                  ),

                  const SizedBox(height: 8),
                  FilledButton.icon(
                    onPressed: _toggleFlashlight, //turn on flashlight
                    icon: Icon(
                      _flashOn ? Icons.flashlight_off : Icons.flashlight_on,
                    ), 
                    label: Text(
                      _flashOn ? "Turn off flashlight" : "Use device flashlight", 
                    ),
                  ),

                  const SizedBox(height: 20),
                  //Pull pill handle
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0x331C1F22),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

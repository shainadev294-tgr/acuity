import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Future<XFile?> showCameraScreen(BuildContext context) {
  return showGeneralDialog<XFile>(
    context: context,
    barrierDismissible: true,
    barrierLabel: "Close scanner",
    barrierColor: const Color(0x991C1F22),
    transitionDuration: const Duration(milliseconds: 280), 
    pageBuilder: (context, animation, secondaryAnimation) {
      return const CameraScreen();
    },
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation, 
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.08),
            end: Offset.zero,
            ).animate(curved),
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.96, end: 1.0).animate(curved),
              child: child,
              ),
          ),
      );
    },

  );
}

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  CameraController? _controller;
  bool _isInitializing = true;
  bool _isTakingPhoto = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _initBackCamera();
  }

  Future<void> _initBackCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        setState(() {
          _errorMessage = "No camera found on this device";
          _isInitializing = false;
        });
        return;
      }

    final backCamera = cameras.firstWhere(
      (cam) => cam.lensDirection == CameraLensDirection.back,
      orElse: () => cameras.first
    );

    final controller = CameraController(
      backCamera, 
      ResolutionPreset.high,
      enableAudio: false,
    );

    await controller.initialize();
    if (!mounted) {
      await controller.dispose();
      return;
    }

    setState(() {
      _controller = controller;
      _isInitializing = false;
    });
  } on CameraException catch (e) {
    setState(() {
      _errorMessage = e.code == "CameraAccessDenied"
        ? "Camera permission denied. Enable it in Settings."
        : "Could not open camera: ${e.description ?? e.code}";
      _isInitializing = false;
    });
  }
}

Future<void> _takePhoto() async {
  final controller = _controller;
  if (controller == null || !controller.value.isInitialized || _isTakingPhoto) {
    return;
  }

  setState(() => _isTakingPhoto = true);
  HapticFeedback.mediumImpact();

  try {
    final XFile photo = await controller.takePicture();
    if (mounted) {
      Navigator.of(context).pop(photo);
    }
  } catch (e) {
    if (mounted) {
      setState(() {
        _isTakingPhoto = false;
        _errorMessage = "Failed to capture photo.";
      });
    }
  }
}

@override
void dispose() {
  _controller?.dispose();
  super.dispose();
}

@override
Widget build(BuildContext context) {
  return Center(
    child: Material(
      color: const Color(0xFFF6F5F0),
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        height: MediaQuery.of(context).size.height * 0.68,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 12, 10),
              child: Row (
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Scan contact box",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1C1F22),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Color(0xFF1C1F22)),
                    onPressed:() => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),

             Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      width: double.infinity,
                      color: const Color(0xFF1C1F22),
                      child: _buildCameraBody(),
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(vertical:20),
                child: GestureDetector(
                  onTap: _takePhoto,
                  child: AnimatedScale(
                    scale: _isTakingPhoto ? 0.9 : 1.0,
                    duration: const Duration(milliseconds: 120),
                    child: Container(
                      width: 68,
                      height: 68,
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF4E7A61),
                          width: 3,
                        ),
                      ),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _isTakingPhoto
                            ? const Color(0xFFD98A2B)
                            : const Color(0xFF4E7A61),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCameraBody() {
    if (_isInitializing) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFF4E7A61)),
      );
    }
    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            _errorMessage!,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Color(0xFFF6F5F0)),
          ),
        ),
      );
    }
    final controller = _controller!;
    return FittedBox(
      fit: BoxFit.cover,
      child: SizedBox(
        width: controller.value.previewSize?.height ?? 1,
        height: controller.value.previewSize?.width ?? 1,
        child: CameraPreview(controller),
      ),
    );
  }
}
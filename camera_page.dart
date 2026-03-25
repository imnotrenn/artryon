import 'dart:async';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:permission_handler/permission_handler.dart';

class CameraPage extends StatefulWidget {
  final String overlayImage; // asset path or network URL
  final String shoeName;

  const CameraPage({
    Key? key,
    required this.overlayImage,
    required this.shoeName,
  }) : super(key: key);

  @override
  _CameraPageState createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  CameraController? _controller;
  List<CameraDescription>? _cameras;
  bool _isCameraReady = false;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    // Request camera permission
    var status = await Permission.camera.request();
    if (status != PermissionStatus.granted) {
      print('Camera permission denied');
      return;
    }

    // Get available cameras
    _cameras = await availableCameras();
    if (_cameras == null || _cameras!.isEmpty) {
      print('No cameras available');
      return;
    }

    // Use the rear camera if available, otherwise the first camera
    final camera = _cameras!.firstWhere(
      (cam) => cam.lensDirection == CameraLensDirection.back,
      orElse: () => _cameras!.first,
    );

    _controller = CameraController(camera, ResolutionPreset.medium);
    await _controller!.initialize();
    setState(() {
      _isCameraReady = true;
    });
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isCameraReady) {
      return Scaffold(
        appBar: AppBar(title: const Text('Camera Page')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('AR Try-On'),
        backgroundColor: Colors.transparent,
      ),
      body: Stack(
        children: [
          // Camera preview
          CameraPreview(_controller!),
          // Bottom overlay: shoe name and shoe image
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 40.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Shoe name (displayed above the image)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      widget.shoeName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Shoe image
                  _buildOverlayImage(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverlayImage() {
    Widget imageWidget;
    if (widget.overlayImage.startsWith('http')) {
      imageWidget = Image.network(
        widget.overlayImage,
        width: 200,
        height: 200,
        fit: BoxFit.contain,
        opacity: const AlwaysStoppedAnimation(0.8),
      );
    } else {
      imageWidget = Image.asset(
        widget.overlayImage,
        width: 200,
        height: 200,
        fit: BoxFit.contain,
        opacity: const AlwaysStoppedAnimation(0.8),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(16), // adjust as needed
      child: imageWidget,
    );
  }
}
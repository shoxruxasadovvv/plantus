// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:camera/camera.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ChatsCameraWidget extends StatefulWidget {
  const ChatsCameraWidget({
    Key? key,
    this.width,
    this.height,
    required this.onCapture,
    required this.onClose,
    this.closeIcon,
    this.activeLightIcon,
    this.disabledLightIcon,
    this.rotateCameraIcon,
  }) : super(key: key);

  final double? width;
  final double? height;
  final Future<dynamic> Function(FFUploadedFile uploadedFile) onCapture;
  final Future<dynamic> Function() onClose;
  final Widget? closeIcon;
  final Widget? activeLightIcon;
  final Widget? disabledLightIcon;
  final Widget? rotateCameraIcon;

  @override
  _ChatsCameraWidgetState createState() => _ChatsCameraWidgetState();
}

class _ChatsCameraWidgetState extends State<ChatsCameraWidget> {
  CameraController? _cameraController;
  List<CameraDescription>? _cameras;
  int _selectedCameraIndex = 0;
  bool _isFlashOn = false;
  bool _isInitialized = false;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      _cameras = await availableCameras();
      if (_cameras != null && _cameras!.isNotEmpty) {
        await _setupCamera(_selectedCameraIndex);
      }
    } catch (e) {
      print('Error initializing camera: $e');
    }
  }

  Future<void> _setupCamera(int cameraIndex) async {
    if (_cameras == null || _cameras!.isEmpty) return;

    if (_cameraController != null) {
      await _cameraController!.dispose();
    }

    _cameraController = CameraController(
      _cameras![cameraIndex],
      ResolutionPreset.high,
      enableAudio: false,
    );

    try {
      await _cameraController!.initialize();
      if (mounted) {
        setState(() {
          _isInitialized = true;
        });
      }
    } catch (e) {
      print('Error setting up camera: $e');
    }
  }

  Future<void> _toggleFlash() async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return;
    }

    try {
      if (_isFlashOn) {
        await _cameraController!.setFlashMode(FlashMode.off);
      } else {
        await _cameraController!.setFlashMode(FlashMode.torch);
      }
      setState(() {
        _isFlashOn = !_isFlashOn;
      });
    } catch (e) {
      print('Error toggling flash: $e');
    }
  }

  Future<void> _rotateCamera() async {
    if (_cameras == null || _cameras!.length < 2) return;

    setState(() {
      _selectedCameraIndex = (_selectedCameraIndex + 1) % _cameras!.length;
      _isInitialized = false;
      _isFlashOn = false;
    });

    await _setupCamera(_selectedCameraIndex);
  }

  // Helper function to convert file path to FFUploadedFile
  Future<FFUploadedFile> _pathToFFUploadedFile(String path) async {
    final file = File(path);
    final bytes = await file.readAsBytes();
    final fileName = path.split('/').last;

    return FFUploadedFile(
      name: fileName,
      bytes: bytes,
    );
  }

  Future<void> _captureImage() async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return;
    }

    try {
      final XFile image = await _cameraController!.takePicture();

      // Convert path to FFUploadedFile
      final uploadedFile = await _pathToFFUploadedFile(image.path);
      await widget.onCapture(uploadedFile);
    } catch (e) {
      print('Error capturing image: $e');
    }
  }

  Future<void> _pickFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
      );
      if (image != null) {
        // Convert path to FFUploadedFile
        final uploadedFile = await _pathToFFUploadedFile(image.path);
        await widget.onCapture(uploadedFile);
      }
    } catch (e) {
      print('Error picking from gallery: $e');
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  Widget _buildIconButton({
    required VoidCallback onTap,
    required Widget? customIcon,
    required IconData fallbackIcon,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.5),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: customIcon ??
              Icon(
                fallbackIcon,
                color: Colors.white,
                size: 24,
              ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final topPadding = MediaQuery.of(context).padding.top;
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Container(
      width: widget.width ?? screenSize.width,
      height: widget.height ?? screenSize.height,
      color: Colors.black,
      child: Column(
        children: [
          // Top Header with icons
          Padding(
            padding: EdgeInsets.only(
              top: topPadding + 8,
              left: 16,
              right: 16,
              bottom: 16,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildIconButton(
                  onTap: () => widget.onClose(),
                  customIcon: widget.closeIcon,
                  fallbackIcon: Icons.close,
                ),
                Row(
                  children: [
                    _buildIconButton(
                      onTap: _toggleFlash,
                      customIcon: _isFlashOn
                          ? widget.activeLightIcon
                          : widget.disabledLightIcon,
                      fallbackIcon:
                          _isFlashOn ? Icons.flash_on : Icons.flash_off,
                    ),
                    SizedBox(width: 12),
                    if (_cameras != null && _cameras!.length > 1)
                      _buildIconButton(
                        onTap: _rotateCamera,
                        customIcon: widget.rotateCameraIcon,
                        fallbackIcon: Icons.cameraswitch,
                      ),
                  ],
                ),
              ],
            ),
          ),

          // Camera Preview with proper aspect ratio
          Expanded(
            child: Stack(
              children: [
                // Camera with 3:4 container, BoxFit.cover style for all devices
                if (_isInitialized && _cameraController != null)
                  Center(
                    child: AspectRatio(
                      aspectRatio: 3 / 4, // Container aspect ratio
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: FittedBox(
                          fit: BoxFit.cover,
                          child: SizedBox(
                            width: _cameraController!.value.previewSize!.height,
                            height: _cameraController!.value.previewSize!.width,
                            child: CameraPreview(_cameraController!),
                          ),
                        ),
                      ),
                    ),
                  )
                else
                  Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFF00D47E),
                    ),
                  ),

                // Corner brackets overlay - 1:1 aspect ratio centered
                if (_isInitialized)
                  Center(
                    child: AspectRatio(
                      aspectRatio: 1 / 1, // 1:1 square format
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: CustomPaint(
                          painter: CornerBracketsPainter(),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Bottom Controls
          Padding(
            padding: EdgeInsets.only(
              left: 32,
              right: 32,
              bottom: bottomPadding + 32,
              top: 16,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Gallery Button
                GestureDetector(
                  onTap: _pickFromGallery,
                  child: Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withOpacity(0.4),
                        width: 2,
                      ),
                      image: DecorationImage(
                        image: const AssetImage(
                          'assets/images/Gallery.png',
                        ) as ImageProvider,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                // Capture Button
                GestureDetector(
                  onTap: _captureImage,
                  child: Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                    ),
                    child: Center(
                      child: Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                ),
                // Empty space for balance (same size as gallery button)
                SizedBox(width: 52, height: 52),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Custom painter for corner brackets
class CornerBracketsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final bracketLength = 50.0;
    final radius = 32.0; // Border radius

    // Top-left corner with rounded edge
    final topLeftPath = Path()
      ..moveTo(0, bracketLength)
      ..lineTo(0, radius)
      ..arcToPoint(
        Offset(radius, 0),
        radius: Radius.circular(radius),
        clockwise: true,
      )
      ..lineTo(bracketLength, 0);
    canvas.drawPath(topLeftPath, paint);

    // Top-right corner with rounded edge
    final topRightPath = Path()
      ..moveTo(size.width - bracketLength, 0)
      ..lineTo(size.width - radius, 0)
      ..arcToPoint(
        Offset(size.width, radius),
        radius: Radius.circular(radius),
        clockwise: true,
      )
      ..lineTo(size.width, bracketLength);
    canvas.drawPath(topRightPath, paint);

    // Bottom-left corner with rounded edge
    final bottomLeftPath = Path()
      ..moveTo(0, size.height - bracketLength)
      ..lineTo(0, size.height - radius)
      ..arcToPoint(
        Offset(radius, size.height),
        radius: Radius.circular(radius),
        clockwise: false,
      )
      ..lineTo(bracketLength, size.height);
    canvas.drawPath(bottomLeftPath, paint);

    // Bottom-right corner with rounded edge
    final bottomRightPath = Path()
      ..moveTo(size.width - bracketLength, size.height)
      ..lineTo(size.width - radius, size.height)
      ..arcToPoint(
        Offset(size.width, size.height - radius),
        radius: Radius.circular(radius),
        clockwise: false,
      )
      ..lineTo(size.width, size.height - bracketLength);
    canvas.drawPath(bottomRightPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

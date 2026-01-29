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
import 'dart:async';
import 'dart:ui' as ui;
import 'package:flutter/services.dart'; // ← YANGI: Vibration uchun

class CameraScannerWidget extends StatefulWidget {
  const CameraScannerWidget({
    Key? key,
    this.width,
    this.height,
    this.initialMode,
    required this.onCapture,
    required this.onInfo,
    required this.onClose,
    this.closeIcon,
    this.activeLightIcon,
    this.disabledLightIcon,
    this.rotateCameraIcon,
    this.infoIcon,
  }) : super(key: key);

  final double? width;
  final double? height;
  final ScannerMode? initialMode;
  final Future<dynamic> Function(
      List<FFUploadedFile> uploadedFiles, ScannerMode mode) onCapture;
  final Future<dynamic> Function() onInfo;
  final Future<dynamic> Function() onClose;
  final Widget? closeIcon;
  final Widget? activeLightIcon;
  final Widget? disabledLightIcon;
  final Widget? rotateCameraIcon;
  final Widget? infoIcon;

  @override
  _CameraScannerWidgetState createState() => _CameraScannerWidgetState();
}

class _CameraScannerWidgetState extends State<CameraScannerWidget> {
  CameraController? _cameraController;
  List<CameraDescription>? _cameras;
  int _selectedCameraIndex = 0;
  bool _isFlashOn = false;
  bool _isInitialized = false;
  final ImagePicker _picker = ImagePicker();

  ScannerMode _selectedMode = ScannerMode.Identify;
  List<String> _capturedImages = [];
  final int _maxMultipleImages = 3;

  final PageController _modePageController = PageController(
    viewportFraction: 0.35,
    initialPage: 0,
  );
  int _currentModeIndex = 0;

  bool _isAnalyzing = false;
  int _currentLoadingStep = 0;
  Timer? _loadingTimer;

  final List<Map<String, String>> _loadingSteps = [
    {
      'title': 'Scanning plant',
      'subtitle': 'Looking at leaf shape, color, and texture'
    },
    {
      'title': 'Identifying species',
      'subtitle': 'Matching your plant with our plant database'
    },
    {
      'title': 'Analyzing condition',
      'subtitle': 'Checking signs of stress, health, or growth'
    },
    {
      'title': 'Preparing care tips',
      'subtitle': 'Personalizing care advice just for your plant'
    },
  ];

  @override
  void initState() {
    super.initState();
    _selectedMode = widget.initialMode ?? ScannerMode.Identify;
    _currentModeIndex = ScannerMode.values.indexOf(_selectedMode);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_modePageController.hasClients) {
        _modePageController.jumpToPage(_currentModeIndex);
      }
    });
    _initializeCamera();
  }

  @override
  void didUpdateWidget(CameraScannerWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialMode != widget.initialMode &&
        widget.initialMode != null) {
      setState(() {
        _selectedMode = widget.initialMode!;
        _currentModeIndex = ScannerMode.values.indexOf(_selectedMode);
        _capturedImages.clear();
      });
      if (_modePageController.hasClients) {
        _modePageController.animateToPage(
          _currentModeIndex,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    }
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

  void _clearCapturedImages() {
    if (mounted) {
      setState(() {
        _capturedImages.clear();
      });
    }
  }

  void _startLoadingAnimation() {
    setState(() {
      _isAnalyzing = true;
      _currentLoadingStep = 0;
    });

    _loadingTimer?.cancel();
    _loadingTimer = Timer.periodic(Duration(milliseconds: 1500), (timer) {
      if (mounted && _isAnalyzing) {
        setState(() {
          if (_currentLoadingStep < _loadingSteps.length - 1) {
            _currentLoadingStep++;
          } else {
            _currentLoadingStep = 0;
          }
        });
      }
    });
  }

  void _stopLoadingAnimation() {
    _loadingTimer?.cancel();
    if (mounted) {
      setState(() {
        _isAnalyzing = false;
        _currentLoadingStep = 0;
      });
    }
  }

  // ← YANGI: Vibration trigger
  void _triggerVibration() {
    if (FFAppState().Vibration) {
      try {
        HapticFeedback.mediumImpact();
        debugPrint('📳 Vibration triggered');
      } catch (e) {
        debugPrint('❌ Vibration error: $e');
      }
    }
  }

  Future<FFUploadedFile> _pathToFFUploadedFile(String path) async {
    final file = File(path);
    final bytes = await file.readAsBytes();
    final fileName = path.split('/').last;

    return FFUploadedFile(
      name: fileName,
      bytes: bytes,
    );
  }

  Future<List<FFUploadedFile>> _pathsToFFUploadedFiles(
      List<String> paths) async {
    List<FFUploadedFile> uploadedFiles = [];

    for (String path in paths) {
      final uploadedFile = await _pathToFFUploadedFile(path);
      uploadedFiles.add(uploadedFile);
    }

    return uploadedFiles;
  }

  Future<void> _captureImage() async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return;
    }

    try {
      // ← YANGI: Capture boshida vibration
      _triggerVibration();

      final XFile image = await _cameraController!.takePicture();

      if (_selectedMode == ScannerMode.Multiple ||
          _selectedMode == ScannerMode.Diagnose) {
        if (_capturedImages.length < _maxMultipleImages) {
          setState(() {
            _capturedImages.add(image.path);
          });

          if (_capturedImages.length == _maxMultipleImages) {
            _startLoadingAnimation();
            final uploadedFiles =
                await _pathsToFFUploadedFiles(_capturedImages);
            await widget.onCapture(uploadedFiles, _selectedMode);
            _stopLoadingAnimation();
            _clearCapturedImages();
          }
        }
      } else {
        setState(() {
          _capturedImages.add(image.path);
        });
        _startLoadingAnimation();
        final uploadedFiles = await _pathsToFFUploadedFiles([image.path]);
        await widget.onCapture(uploadedFiles, _selectedMode);
        _stopLoadingAnimation();
        _clearCapturedImages();
      }
    } catch (e) {
      print('Error capturing image: $e');
      _stopLoadingAnimation();
    }
  }

  Future<void> _pickFromGallery() async {
    try {
      if (_selectedMode == ScannerMode.Multiple ||
          _selectedMode == ScannerMode.Diagnose) {
        final List<XFile> images = await _picker.pickMultiImage();
        if (images.isNotEmpty) {
          List<String> paths =
              images.take(_maxMultipleImages).map((e) => e.path).toList();

          setState(() {
            _capturedImages = paths;
          });

          _startLoadingAnimation();
          final uploadedFiles = await _pathsToFFUploadedFiles(paths);
          await widget.onCapture(uploadedFiles, _selectedMode);
          _stopLoadingAnimation();
          _clearCapturedImages();
        }
      } else {
        final XFile? image = await _picker.pickImage(
          source: ImageSource.gallery,
        );
        if (image != null) {
          setState(() {
            _capturedImages.add(image.path);
          });
          _startLoadingAnimation();
          final uploadedFiles = await _pathsToFFUploadedFiles([image.path]);
          await widget.onCapture(uploadedFiles, _selectedMode);
          _stopLoadingAnimation();
          _clearCapturedImages();
        }
      }
    } catch (e) {
      print('Error picking from gallery: $e');
      _stopLoadingAnimation();
    }
  }

  void _removeImage(int index) {
    setState(() {
      _capturedImages.removeAt(index);
    });
  }

  void _onModeChanged(int index) {
    setState(() {
      _currentModeIndex = index;
      _selectedMode = ScannerMode.values[index];
      _capturedImages.clear();
    });
  }

  @override
  void dispose() {
    _loadingTimer?.cancel();
    _cameraController?.dispose();
    _modePageController.dispose();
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

  Widget _buildModeItem(ScannerMode mode, int index) {
    bool isSelected = _currentModeIndex == index;
    String modeText = mode.toString().split('.').last;

    return GestureDetector(
      onTap: () {
        _modePageController.animateToPage(
          index,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? 24 : 20,
          vertical: isSelected ? 10 : 8,
        ),
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFF1FC85C) : Colors.transparent,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Text(
          modeText,
          style: TextStyle(
            color: Colors.white,
            fontSize: isSelected ? 18 : 16,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            fontFamily: 'Albert Sans',
          ),
        ),
      ),
    );
  }

  Widget _buildCapturedImageThumbnail(String imagePath, int index) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.white,
              width: 1.5,
            ),
            image: DecorationImage(
              image: FileImage(File(imagePath)),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          top: -6,
          right: -6,
          child: GestureDetector(
            onTap: () => _removeImage(index),
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.close,
                color: Colors.white,
                size: 14,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptySlot() {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.transparent,
      ),
      child: CustomPaint(
        painter: DashedBorderPainter(
          color: Colors.white,
          strokeWidth: 1.5,
          borderRadius: 12,
        ),
        child: Center(
          child: Icon(
            Icons.add_photo_alternate_outlined,
            color: Colors.white.withOpacity(0.5),
            size: 24,
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingOverlay() {
    final currentStep = _loadingSteps[_currentLoadingStep];
    final progress = (_currentLoadingStep + 1) / _loadingSteps.length;

    return Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.black.withOpacity(0.9),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (_capturedImages.isNotEmpty)
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white,
                  width: 6,
                ),
              ),
              child: ClipOval(
                child: Image.file(
                  File(_capturedImages[0]),
                  width: 188,
                  height: 188,
                  fit: BoxFit.cover,
                ),
              ),
            )
          else
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white,
                  width: 6,
                ),
                color: Colors.white.withOpacity(0.1),
              ),
              child: Icon(
                Icons.local_florist,
                size: 80,
                color: Colors.white.withOpacity(0.5),
              ),
            ),
          SizedBox(height: 40),
          Text(
            currentStep['title']!,
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w600,
              fontFamily: 'Albert Sans',
            ),
          ),
          SizedBox(height: 8),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              currentStep['subtitle']!,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFFD0D2D6),
                fontSize: 16,
                fontWeight: FontWeight.w500,
                fontFamily: 'Albert Sans',
              ),
            ),
          ),
          SizedBox(height: 40),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 60),
            child: Column(
              children: [
                TweenAnimationBuilder<double>(
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                  tween: Tween(begin: 0.0, end: progress),
                  builder: (context, value, child) {
                    return Container(
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: value,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Color(0xFF1FC85C),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(height: 12),
                Text(
                  'Analyzing... ${_currentLoadingStep + 1}/${_loadingSteps.length}',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Albert Sans',
                  ),
                ),
              ],
            ),
          ),
        ],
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
      child: Stack(
        children: [
          Column(
            children: [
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
              Expanded(
                child: Stack(
                  children: [
                    if (_isInitialized && _cameraController != null)
                      Center(
                        child: AspectRatio(
                          aspectRatio: 3 / 4,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(24),
                            child: FittedBox(
                              fit: BoxFit.cover,
                              child: SizedBox(
                                width: _cameraController!
                                    .value.previewSize!.height,
                                height:
                                    _cameraController!.value.previewSize!.width,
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
                    if (_isInitialized)
                      Center(
                        child: AspectRatio(
                          aspectRatio: 1 / 1,
                          child: Padding(
                            padding: EdgeInsets.all(20),
                            child: CustomPaint(
                              painter: CornerBracketsPainter(),
                            ),
                          ),
                        ),
                      ),
                    if ((_selectedMode == ScannerMode.Multiple ||
                            _selectedMode == ScannerMode.Diagnose) &&
                        _capturedImages.isNotEmpty)
                      Positioned(
                        bottom: 20,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: Container(
                            margin: EdgeInsets.only(bottom: 24),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                for (int i = 0;
                                    i < _capturedImages.length;
                                    i++) ...[
                                  _buildCapturedImageThumbnail(
                                      _capturedImages[i], i),
                                  if (i < 2) SizedBox(width: 12),
                                ],
                                for (int i = _capturedImages.length;
                                    i < _maxMultipleImages;
                                    i++) ...[
                                  if (i > 0) SizedBox(width: 12),
                                  _buildEmptySlot(),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Container(
                height: 60,
                margin: EdgeInsets.symmetric(vertical: 12),
                child: PageView.builder(
                  controller: _modePageController,
                  onPageChanged: _onModeChanged,
                  itemCount: ScannerMode.values.length,
                  itemBuilder: (context, index) {
                    return Center(
                      child: _buildModeItem(ScannerMode.values[index], index),
                    );
                  },
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  left: 32,
                  right: 32,
                  bottom: bottomPadding + 32,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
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
                    _buildIconButton(
                      onTap: () => widget.onInfo(),
                      customIcon: widget.infoIcon,
                      fallbackIcon: Icons.info_outline,
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (_isAnalyzing) _buildLoadingOverlay(),
        ],
      ),
    );
  }
}

class DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double borderRadius;
  final double dashWidth;
  final double dashSpace;

  DashedBorderPainter({
    required this.color,
    required this.strokeWidth,
    required this.borderRadius,
    this.dashWidth = 5,
    this.dashSpace = 3,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Radius.circular(borderRadius),
      ));

    final dashPath = _createDashedPath(path, dashWidth, dashSpace);
    canvas.drawPath(dashPath, paint);
  }

  Path _createDashedPath(Path source, double dashWidth, double dashSpace) {
    final Path dest = Path();
    for (ui.PathMetric metric in source.computeMetrics()) {
      double distance = 0.0;
      bool draw = true;
      while (distance < metric.length) {
        final double length = draw ? dashWidth : dashSpace;
        if (distance + length > metric.length) {
          if (draw) {
            dest.addPath(
              metric.extractPath(distance, metric.length),
              Offset.zero,
            );
          }
          break;
        }
        if (draw) {
          dest.addPath(
            metric.extractPath(distance, distance + length),
            Offset.zero,
          );
        }
        distance += length;
        draw = !draw;
      }
    }
    return dest;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class CornerBracketsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final bracketLength = 50.0;
    final radius = 32.0;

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

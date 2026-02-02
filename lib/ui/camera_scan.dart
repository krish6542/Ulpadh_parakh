import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:camera/camera.dart';
import 'package:provider/provider.dart';
import '../logic/state_provider.dart';
import '../services/vision_service.dart';
import '../services/mock_data_service.dart';
import '../models/produce_item.dart';

/// Camera Scan Screen - Live camera feed with quality overlay
/// 
/// Features:
/// - Live camera preview
/// - Real-time quality detection overlay
/// - Manual capture button
/// - Auto-detection mode (optional)
class CameraScanScreen extends StatefulWidget {
  const CameraScanScreen({super.key});

  @override
  State<CameraScanScreen> createState() => _CameraScanScreenState();
}

class _CameraScanScreenState extends State<CameraScanScreen> with WidgetsBindingObserver {
  CameraController? _controller;
  List<CameraDescription>? _cameras;
  bool _isInitialized = false;
  bool _isCapturing = false;
  
  // Live prediction overlay
  String _liveQuality = '';
  int _liveScore = 0;
  bool _showOverlay = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      _cameras = await availableCameras();
      if (_cameras != null && _cameras!.isNotEmpty) {
        _controller = CameraController(
          _cameras![0],
          ResolutionPreset.high,
          enableAudio: false,
          imageFormatGroup: ImageFormatGroup.jpeg,
        );
        await _controller!.initialize();
        if (mounted) {
          setState(() => _isInitialized = true);
        }
      }
    } catch (e) {
      debugPrint('Camera initialization error: $e');
      if (mounted) {
        setState(() => _isInitialized = true);
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_controller == null || !_controller!.value.isInitialized) return;
    if (state == AppLifecycleState.inactive) {
      _controller?.dispose();
    } else if (state == AppLifecycleState.resumed) {
      _initializeCamera();
    }
  }

  Future<void> _captureAndAnalyze() async {
    if (_isCapturing) return;
    setState(() => _isCapturing = true);

    final appState = context.read<AppState>();
    appState.setProcessing(true);

    try {
      // TODO: Replace with real TFLite inference
      // final XFile image = await _controller!.takePicture();
      // final result = await VisionService.analyze(await image.readAsBytes());
      
      // Hackathon Fix: Use mock data
      final produceItem = await MockDataService.analyzeProduce();
      appState.setCurrentScan(produceItem);
      
      // Navigate to result
      if (mounted) {
        Navigator.pushNamed(context, '/decision');
      }
    } catch (e) {
      debugPrint('Capture error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error analyzing produce: $e')),
      );
    } finally {
      appState.setProcessing(false);
      if (mounted) {
        setState(() => _isCapturing = false);
      }
    }
  }

  /// Simulate live quality detection
  void _updateLiveOverlay(String quality, int score) {
    setState(() {
      _liveQuality = quality;
      _liveScore = score;
      _showOverlay = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Camera Preview
          _buildCameraPreview(),
          
          // Scanning Frame Overlay
          _buildScanningFrame(),
          
          // Quality Overlay (Real-time detection)
          if (_showOverlay) _buildQualityOverlay(),
          
          // Top Bar
          _buildTopBar(),
          
          // Bottom Controls
          _buildBottomControls(),
          
          // Processing Overlay
          if (_isCapturing) _buildProcessingOverlay(),
        ],
      ),
    );
  }

  Widget _buildCameraPreview() {
    if (!_isInitialized) {
      return Container(
        color: const Color(0xFF1a1a2e),
        child: const Center(
          child: CircularProgressIndicator(color: Color(0xFF43A047)),
        ),
      );
    }

    if (_controller != null && _controller!.value.isInitialized) {
      return SizedBox.expand(
        child: FittedBox(
          fit: BoxFit.cover,
          child: SizedBox(
            width: _controller!.value.previewSize!.height,
            height: _controller!.value.previewSize!.width,
            child: CameraPreview(_controller!),
          ),
        ),
      );
    }

    // Demo placeholder
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1a1a2e), Color(0xFF16213e)],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.eco, size: 100, color: Colors.white.withOpacity(0.3)),
            const SizedBox(height: 20),
            Text(
              'Position Tomato in Frame',
              style: GoogleFonts.poppins(color: Colors.white54, fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScanningFrame() {
    return Center(
      child: Container(
        width: 300,
        height: 300,
        decoration: BoxDecoration(
          border: Border.all(
            color: _showOverlay 
                ? (_liveScore > 70 ? const Color(0xFF43A047) : Colors.red)
                : const Color(0xFF43A047),
            width: 3,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Stack(
          children: [
            // Corner markers
            ..._buildCornerMarkers(),
            // Center instruction
            if (!_showOverlay)
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Place produce here',
                    style: GoogleFonts.poppins(color: Colors.white, fontSize: 14),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildCornerMarkers() {
    final color = _showOverlay 
        ? (_liveScore > 70 ? const Color(0xFF43A047) : Colors.red)
        : const Color(0xFF43A047);
    
    return [
      Positioned(top: 0, left: 0, child: _buildCorner(color, true, true)),
      Positioned(top: 0, right: 0, child: _buildCorner(color, true, false)),
      Positioned(bottom: 0, left: 0, child: _buildCorner(color, false, true)),
      Positioned(bottom: 0, right: 0, child: _buildCorner(color, false, false)),
    ];
  }

  Widget _buildCorner(Color color, bool top, bool left) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        border: Border(
          top: top ? BorderSide(color: color, width: 4) : BorderSide.none,
          bottom: !top ? BorderSide(color: color, width: 4) : BorderSide.none,
          left: left ? BorderSide(color: color, width: 4) : BorderSide.none,
          right: !left ? BorderSide(color: color, width: 4) : BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildQualityOverlay() {
    final isGood = _liveScore > 70;
    return Positioned(
      top: MediaQuery.of(context).size.height * 0.25,
      left: 0,
      right: 0,
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          decoration: BoxDecoration(
            color: isGood ? const Color(0xFF43A047) : Colors.red,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: (isGood ? const Color(0xFF43A047) : Colors.red).withOpacity(0.5),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isGood ? Icons.check_circle : Icons.warning,
                color: Colors.white,
                size: 28,
              ),
              const SizedBox(width: 10),
              Text(
                '$_liveQuality $_liveScore%',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Back Button
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.black45,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_back, color: Colors.white, size: 22),
              ),
            ),
            // Status Indicator
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.black45,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: Color(0xFF43A047),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'AI Ready',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            // Demo Mode Toggle
            GestureDetector(
              onTap: () => _updateLiveOverlay('Fresh', 85),
              child: Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.black45,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.auto_awesome, color: Colors.white, size: 22),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomControls() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
          ),
        ),
        child: Column(
          children: [
            // Capture Button
            GestureDetector(
              onTap: _captureAndAnalyze,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 4),
                ),
                child: Container(
                  margin: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: _isCapturing
                          ? [Colors.grey, Colors.grey.shade700]
                          : [const Color(0xFF43A047), const Color(0xFF2E7D32)],
                    ),
                  ),
                  child: Icon(
                    _isCapturing ? Icons.hourglass_top : Icons.camera,
                    color: Colors.white,
                    size: 35,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              _isCapturing ? 'Analyzing...' : 'Tap to Analyze',
              style: GoogleFonts.poppins(color: Colors.white70, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProcessingOverlay() {
    return Container(
      color: Colors.black87,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(
              color: Color(0xFF43A047),
              strokeWidth: 4,
            ),
            const SizedBox(height: 24),
            Text(
              'Analyzing Quality...',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

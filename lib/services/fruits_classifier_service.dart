/// Fruits-360 Classifier Service for Fasal-Parakh
/// 
/// Uses the trained TFLite model to classify fruits and vegetables.
/// Model: MobileNetV2 transfer learning on Fruits-360 dataset (245 classes)

import 'dart:convert';
import 'dart:typed_data';
import 'dart:math';
import 'package:flutter/services.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;

class FruitsClassifierService {
  static Interpreter? _interpreter;
  static Map<int, String> _labels = {};
  static bool _isModelLoaded = false;
  
  static const String _modelPath = 'assets/models/fruits_classifier.tflite';
  static const String _labelsPath = 'assets/models/fruits_labels.json';
  static const int _inputSize = 224;
  static const int _numClasses = 245;

  /// Load the TFLite model and labels
  static Future<bool> loadModel() async {
    if (_isModelLoaded) return true;
    
    try {
      // Load model
      _interpreter = await Interpreter.fromAsset(_modelPath);
      print('FruitsClassifier: Model loaded successfully');
      
      // Load labels
      final labelsJson = await rootBundle.loadString(_labelsPath);
      final Map<String, dynamic> labelsMap = json.decode(labelsJson);
      _labels = labelsMap.map((key, value) => MapEntry(int.parse(key), value as String));
      print('FruitsClassifier: Loaded ${_labels.length} labels');
      
      _isModelLoaded = true;
      return true;
    } catch (e) {
      print('FruitsClassifier: Error loading model: $e');
      return false;
    }
  }

  /// Classify an image from bytes
  /// Returns top predictions with confidence scores
  static Future<ClassificationResult> classify(Uint8List imageBytes) async {
    if (!_isModelLoaded) {
      final loaded = await loadModel();
      if (!loaded) {
        return ClassificationResult.error('Model not loaded');
      }
    }

    try {
      // Decode and preprocess image
      final image = img.decodeImage(imageBytes);
      if (image == null) {
        return ClassificationResult.error('Failed to decode image');
      }

      // Resize to model input size
      final resizedImage = img.copyResize(image, width: _inputSize, height: _inputSize);
      
      // Convert to input tensor (normalized to 0-1)
      final input = _imageToInput(resizedImage);
      
      // Prepare output buffer
      final output = List.filled(_numClasses, 0.0).reshape([1, _numClasses]);
      
      // Run inference
      _interpreter!.run(input, output);
      
      // Get predictions
      final predictions = _parseOutput(output[0] as List<double>);
      
      return ClassificationResult(
        predictions: predictions,
        topPrediction: predictions.first,
      );
    } catch (e) {
      print('FruitsClassifier: Inference error: $e');
      return ClassificationResult.error('Inference failed: $e');
    }
  }

  /// Convert image to input tensor
  static List<List<List<List<double>>>> _imageToInput(img.Image image) {
    final input = List.generate(
      1,
      (_) => List.generate(
        _inputSize,
        (y) => List.generate(
          _inputSize,
          (x) {
            final pixel = image.getPixel(x, y);
            return [
              pixel.r / 255.0,
              pixel.g / 255.0,
              pixel.b / 255.0,
            ];
          },
        ),
      ),
    );
    return input;
  }

  /// Parse model output to predictions
  static List<Prediction> _parseOutput(List<double> output) {
    // Create list of (index, confidence) pairs
    final indexed = output.asMap().entries.toList();
    
    // Sort by confidence (descending)
    indexed.sort((a, b) => b.value.compareTo(a.value));
    
    // Take top 5 predictions
    return indexed.take(5).map((entry) {
      final label = _labels[entry.key] ?? 'Unknown';
      final simpleName = _simplifyLabel(label);
      return Prediction(
        classIndex: entry.key,
        rawLabel: label,
        label: simpleName,
        confidence: entry.value,
      );
    }).toList();
  }

  /// Simplify label (e.g., "Apple Red 1" -> "Apple Red")
  static String _simplifyLabel(String label) {
    // Remove trailing numbers and clean up
    final cleaned = label.replaceAll(RegExp(r'\s+\d+$'), '').trim();
    return cleaned.isNotEmpty ? cleaned : label;
  }

  /// Get the base produce type from label (e.g., "Apple Red 1" -> "Apple")
  static String getProduceType(String label) {
    final parts = label.split(' ');
    if (parts.isNotEmpty) {
      return parts.first;
    }
    return label;
  }

  /// Check if model is ready
  static bool get isReady => _isModelLoaded;

  /// Release resources
  static void dispose() {
    _interpreter?.close();
    _interpreter = null;
    _isModelLoaded = false;
    _labels.clear();
  }
}

/// Result from classification
class ClassificationResult {
  final List<Prediction> predictions;
  final Prediction? topPrediction;
  final String? error;
  final bool isSuccess;

  ClassificationResult({
    required this.predictions,
    required this.topPrediction,
  })  : error = null,
        isSuccess = true;

  ClassificationResult.error(this.error)
      : predictions = [],
        topPrediction = null,
        isSuccess = false;

  /// Get simplified produce name
  String get produceName => topPrediction?.label ?? 'Unknown';

  /// Get confidence as percentage
  double get confidence => topPrediction?.confidence ?? 0.0;

  /// Get confidence as percentage string
  String get confidencePercent => '${(confidence * 100).toStringAsFixed(1)}%';

  /// Check if confidence is high (>60%)
  bool get isHighConfidence => confidence > 0.60;

  /// Get produce type (base name)
  String get produceType => topPrediction != null 
      ? FruitsClassifierService.getProduceType(topPrediction!.rawLabel)
      : 'Unknown';
}

/// Single prediction
class Prediction {
  final int classIndex;
  final String rawLabel;
  final String label;
  final double confidence;

  Prediction({
    required this.classIndex,
    required this.rawLabel,
    required this.label,
    required this.confidence,
  });

  String get confidencePercent => '${(confidence * 100).toStringAsFixed(1)}%';
}

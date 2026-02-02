/// TFLite Vision Service for Fasal-Parakh
/// 
/// Handles produce classification and quality assessment using TensorFlow Lite.
/// Uses the Fruits-360 trained model for classification (245 classes).
/// Enhanced with color-based analysis for tomato ripeness detection.

import 'dart:typed_data';
import 'fruits_classifier_service.dart';
import 'tomato_color_analyzer.dart';

class VisionService {
  static bool _isModelLoaded = false;

  // Common produce classes (mapped from Fruits-360 dataset)
  static const Map<String, List<String>> produceCategories = {
    'Tomato': ['Tomato', 'Tomato Cherry Red', 'Tomato Maroon', 'Tomato Yellow', 'Tomato Heart'],
    'Potato': ['Potato Red', 'Potato Sweet', 'Potato White'],
    'Onion': ['Onion Red', 'Onion Red Peeled', 'Onion White'],
    'Mango': ['Mango', 'Mango Red'],
    'Banana': ['Banana', 'Banana Lady Finger', 'Banana Red'],
    'Apple': ['Apple', 'Apple Braeburn', 'Apple Crimson Snow', 'Apple Golden', 'Apple Granny Smith', 'Apple Pink Lady', 'Apple Red', 'Apple Red Delicious', 'Apple Red Yellow'],
    'Cabbage': ['Cabbage red', 'Cabbage white'],
    'Carrot': ['Carrot'],
    'Cauliflower': ['Cauliflower'],
    'Cucumber': ['Cucumber', 'Cucumber Ripe', 'Cucumber Ripe 2'],
    'Orange': ['Orange'],
    'Lemon': ['Lemon', 'Lemon Meyer'],
    'Grape': ['Grape Blue', 'Grape Pink', 'Grape White', 'Grape White 2', 'Grape White 3', 'Grape White 4'],
    'Pear': ['Pear', 'Pear 2', 'Pear Abate', 'Pear Forelle', 'Pear Kaiser', 'Pear Monster', 'Pear Red', 'Pear Stone', 'Pear Williams'],
    'Watermelon': ['Watermelon'],
    'Papaya': ['Papaya'],
    'Pineapple': ['Pineapple', 'Pineapple Mini'],
    'Strawberry': ['Strawberry', 'Strawberry Wedge'],
    'Guava': ['Guava'],
    'Pomegranate': ['Pomegranate'],
    'Chili': ['Pepper Red', 'Pepper Green', 'Pepper Orange', 'Pepper Yellow'],
    'Eggplant': ['Eggplant', 'Eggplant Graffiti'],
    'Ginger': ['Ginger Root'],
    'Garlic': ['Garlic'],
  };

  // Produce classes the model can recognize (main categories)
  static List<String> get produceClasses => produceCategories.keys.toList();

  /// Load the TFLite model
  static Future<bool> loadModel() async {
    try {
      final loaded = await FruitsClassifierService.loadModel();
      _isModelLoaded = loaded;
      print('VisionService: Model loaded: $_isModelLoaded');
      return _isModelLoaded;
    } catch (e) {
      print('VisionService: Model loading error: $e');
      return false;
    }
  }

  /// Run inference on camera frame / image
  static Future<VisionResult> analyze(Uint8List imageBytes) async {
    if (!_isModelLoaded) {
      await loadModel();
    }

    // Run classification
    final result = await FruitsClassifierService.classify(imageBytes);

    if (!result.isSuccess) {
      return VisionResult(
        produceClass: 'Unknown',
        confidence: 0.0,
        freshnessScore: 0,
        defects: [],
        error: result.error,
        allPredictions: [],
      );
    }

    // Get the main produce category
    final produceType = _getMainCategory(result.produceName);
    
    // Estimate freshness based on label (if contains "rotten", "ripe", etc.)
    int freshnessScore = _estimateFreshness(result.topPrediction!.rawLabel);
    
    // Detect potential defects from label
    final defects = _detectDefects(result.topPrediction!.rawLabel);
    
    // Detect ripeness level (especially for tomatoes)
    String? ripenessLevel = detectRipeness(result.topPrediction!.rawLabel);
    
    // For tomatoes: Use color-based analysis for more accurate ripeness
    TomatoAnalysisResult? tomatoAnalysis;
    if (produceType.toLowerCase() == 'tomato') {
      tomatoAnalysis = TomatoColorAnalyzer.analyze(imageBytes);
      
      // Use color analysis for more accurate results
      freshnessScore = tomatoAnalysis.ripenessScore.round();
      ripenessLevel = _tomatoRipenessToLevel(tomatoAnalysis.ripeness);
    }

    return VisionResult(
      produceClass: produceType,
      detailedClass: result.produceName,
      confidence: result.confidence,
      freshnessScore: freshnessScore,
      defects: defects,
      allPredictions: result.predictions,
      ripenessLevel: ripenessLevel,
      tomatoAnalysis: tomatoAnalysis,
    );
  }
  
  /// Convert TomatoRipeness enum to ripeness level string
  static String _tomatoRipenessToLevel(TomatoRipeness ripeness) {
    switch (ripeness) {
      case TomatoRipeness.green:
        return 'unripe';       // Green tomato - not ready
      case TomatoRipeness.breaker:
        return 'breaker';      // Just starting to turn
      case TomatoRipeness.turning:
        return 'turning';      // 10-30% red
      case TomatoRipeness.pink:
        return 'pink';         // 30-60% red
      case TomatoRipeness.lightRed:
        return 'light-red';    // 60-90% red - almost ripe
      case TomatoRipeness.red:
        return 'ripe';         // Fully ripe >90% red - SELL NOW!
    }
  }
  /// Get main category from detailed class name
  static String _getMainCategory(String detailedClass) {
    for (final entry in produceCategories.entries) {
      for (final variant in entry.value) {
        if (detailedClass.toLowerCase().startsWith(variant.toLowerCase()) ||
            variant.toLowerCase().startsWith(detailedClass.toLowerCase().split(' ').first)) {
          return entry.key;
        }
      }
    }
    // Return first word as fallback
    return detailedClass.split(' ').first;
  }

  /// Estimate freshness score based on label keywords
  static int _estimateFreshness(String label) {
    final lowerLabel = label.toLowerCase();
    
    if (lowerLabel.contains('rotten') || lowerLabel.contains('rot')) {
      return 15;
    }
    if (lowerLabel.contains('worm') || lowerLabel.contains('hit')) {
      return 25;
    }
    if (lowerLabel.contains('not rippen') || lowerLabel.contains('unripe')) {
      return 60;
    }
    if (lowerLabel.contains('half rippen')) {
      return 70;
    }
    if (lowerLabel.contains('ripe') || lowerLabel.contains('rippen')) {
      return 90;
    }
    // Default: assume fresh
    return 85;
  }

  /// Detect ripeness level for tomatoes based on color keywords
  /// Returns: 'over-ripe', 'ripe', 'semi-ripe', 'unripe', or null if not determinable
  /// 
  /// NOTE: Generic numbered tomato classes (Tomato 1, 2, 3, etc.) in Fruits-360 dataset
  /// are just different varieties, NOT ripeness stages. Only explicit color/ripeness
  /// indicators should trigger specific recommendations. For generic numbered tomatoes,
  /// we return null to let the decision engine use freshnessScore instead.
  static String? _detectTomatoRipeness(String label) {
    final lowerLabel = label.toLowerCase();
    
    // Check if it's a tomato
    if (!lowerLabel.contains('tomato')) {
      return null;
    }
    
    // Over-ripe/Rotting indicators - URGENT SELL
    if (lowerLabel.contains('rotten') ||
        lowerLabel.contains('rot') ||
        lowerLabel.contains('overripe') ||
        lowerLabel.contains('over ripe') ||
        lowerLabel.contains('soft') ||
        lowerLabel.contains('spoil') ||
        lowerLabel.contains('bad')) {
      return 'over-ripe';
    }
    
    // Unripe/Green - HARVEST SOON (explicit indicators only)
    // 'not ripen' is the correct class name in Fruits-360 for unripe tomatoes
    if (lowerLabel.contains('green') ||
        lowerLabel.contains('unripe') ||
        lowerLabel.contains('not ripened') ||
        lowerLabel.contains('not ripen') ||
        lowerLabel.contains('raw')) {
      return 'unripe';
    }

    // Semi-ripe - HOLD (explicit color indicators only)
    // Yellow and orange tomatoes indicate semi-ripe stage
    if (lowerLabel.contains('yellow') ||
        lowerLabel.contains('orange') ||
        lowerLabel.contains('half') ||
        lowerLabel.contains('turning')) {
      return 'semi-ripe';
    }
    
    // Fully Ripe - SELL NOW (explicit indicators only)
    // Only match explicit red/ripe/maroon labels, NOT generic numbered tomatoes
    if (lowerLabel.contains('maroon') ||
        lowerLabel.contains('ripen') || // matches 'ripe', 'ripened', 'rippen'
        (lowerLabel.contains('red') && lowerLabel.contains('cherry'))) {
      return 'ripe';
    }
    
    // For generic numbered tomatoes (Tomato 1, 2, 3, 4, 5, etc.) and just "Tomato"
    // Return null to let the decision engine use freshnessScore-based logic instead
    // This ensures the recommendation is based on actual quality analysis
    return null;
  }

  /// Detect ripeness for any produce (currently supports tomatoes)
  static String? detectRipeness(String label) {
    // Try tomato-specific detection first
    final tomatoRipeness = _detectTomatoRipeness(label);
    if (tomatoRipeness != null) {
      return tomatoRipeness;
    }
    
    // Generic ripeness detection for other produce
    final lowerLabel = label.toLowerCase();
    if (lowerLabel.contains('ripe') || lowerLabel.contains('rippen')) {
      return 'ripe';
    }
    if (lowerLabel.contains('half') || lowerLabel.contains('semi')) {
      return 'semi-ripe';
    }
    if (lowerLabel.contains('green') || lowerLabel.contains('unripe') || lowerLabel.contains('not rippen')) {
      return 'unripe';
    }
    
    return null; // Unknown ripeness
  }

  /// Detect defects from label keywords
  static List<String> _detectDefects(String label) {
    final defects = <String>[];
    final lowerLabel = label.toLowerCase();
    
    if (lowerLabel.contains('rotten') || lowerLabel.contains('rot')) {
      defects.add('Rot detected');
    }
    if (lowerLabel.contains('worm')) {
      defects.add('Worm damage');
    }
    if (lowerLabel.contains('hit')) {
      defects.add('Bruising');
    }
    if (lowerLabel.contains('not rippen') || lowerLabel.contains('unripe')) {
      defects.add('Unripe');
    }
    
    return defects;
  }

  /// Release model resources
  static void dispose() {
    FruitsClassifierService.dispose();
    _isModelLoaded = false;
  }

  /// Check if model is ready
  static bool get isReady => _isModelLoaded;
}

/// Result from vision analysis
class VisionResult {
  final String produceClass;
  final String? detailedClass;
  final double confidence;
  final int freshnessScore;
  final List<String> defects;
  final String? error;
  final List<Prediction> allPredictions;
  final String? ripenessLevel; // 'ripe', 'semi-ripe', 'unripe', 'over-ripe'
  final TomatoAnalysisResult? tomatoAnalysis; // Color-based tomato analysis

  const VisionResult({
    required this.produceClass,
    this.detailedClass,
    required this.confidence,
    required this.freshnessScore,
    required this.defects,
    this.error,
    this.allPredictions = const [],
    this.ripenessLevel,
    this.tomatoAnalysis,
  });

  /// Confidence as percentage string
  String get confidencePercent => '${(confidence * 100).toStringAsFixed(1)}%';

  /// Has high confidence (>60%)
  bool get isHighConfidence => confidence > 0.60;

  /// Has defects detected
  bool get hasDefects => defects.isNotEmpty;
  
  /// Is the result valid
  bool get isValid => error == null && produceClass != 'Unknown';
  
  /// Get top 3 predictions as formatted string
  String get topPredictionsText {
    if (allPredictions.isEmpty) return '';
    return allPredictions.take(3).map((p) => '${p.label}: ${p.confidencePercent}').join('\n');
  }
  
  /// Get ripeness-based recommendation
  String get ripenessRecommendation {
    // Use detailed tomato analysis if available
    if (tomatoAnalysis != null) {
      return tomatoAnalysis!.recommendation;
    }
    
    // Handle all ripeness levels
    switch (ripenessLevel) {
      case 'ripe':
      case 'red':
        return '🔴 SELL NOW - Fully ripe! Best time to sell for maximum price.';
      case 'light-red':
        return '🟠 ALMOST RIPE - Ready in 1-2 days. Can sell to local markets.';
      case 'pink':
        return '🟡 RIPENING - Ready in 2-3 days. Good for nearby markets.';
      case 'turning':
        return '🟡 TURNING - 3-4 days to ripe. Good for transport to distant markets.';
      case 'breaker':
        return '🟢 BREAKER STAGE - 4-5 days to ripe. Best for long-distance shipping.';
      case 'unripe':
      case 'green':
        return '🟢 UNRIPE - 5-7 days to ripe. Store at room temperature.';
      case 'over-ripe':
        return '⚠️ OVER-RIPE - Sell immediately to nearby vendor!';
      default:
        return '';
    }
  }
  
  /// Get tomato color distribution summary
  String get tomatoColorSummary {
    if (tomatoAnalysis == null) return '';
    final ta = tomatoAnalysis!;
    return 'Red: ${ta.redPercentage.toStringAsFixed(1)}% | '
           'Green: ${ta.greenPercentage.toStringAsFixed(1)}% | '
           'Yellow: ${ta.yellowPercentage.toStringAsFixed(1)}%';
  }
  
  /// Get estimated days to full ripeness (tomato only)
  int? get daysToRipe => tomatoAnalysis?.estimatedDaysToRipe;
  
  /// Is this a tomato with color analysis
  bool get hasTomatoAnalysis => tomatoAnalysis != null;
}

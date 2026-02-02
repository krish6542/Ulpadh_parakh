/// Tomato Ripeness Analyzer based on Color Analysis
/// Uses HSV color space to accurately determine tomato ripeness stages
library;

import 'dart:typed_data';
import 'dart:math';
import 'package:image/image.dart' as img;

/// Ripeness stages for tomatoes
enum TomatoRipeness {
  green,      // Fully green, unripe
  breaker,    // First pink/red color appearing
  turning,    // 10-30% red
  pink,       // 30-60% red
  lightRed,   // 60-90% red
  red,        // Fully ripe, >90% red
}

/// Result of tomato color analysis
class TomatoAnalysisResult {
  final TomatoRipeness ripeness;
  final double ripenessScore;      // 0-100
  final double redPercentage;
  final double greenPercentage;
  final double yellowPercentage;
  final int estimatedDaysToRipe;
  final String recommendation;
  final Map<String, double> colorDistribution;

  TomatoAnalysisResult({
    required this.ripeness,
    required this.ripenessScore,
    required this.redPercentage,
    required this.greenPercentage,
    required this.yellowPercentage,
    required this.estimatedDaysToRipe,
    required this.recommendation,
    required this.colorDistribution,
  });

  /// Get ripeness stage name in readable format
  String get ripenessName {
    switch (ripeness) {
      case TomatoRipeness.green:
        return 'Green (Unripe)';
      case TomatoRipeness.breaker:
        return 'Breaker Stage';
      case TomatoRipeness.turning:
        return 'Turning';
      case TomatoRipeness.pink:
        return 'Pink';
      case TomatoRipeness.lightRed:
        return 'Light Red';
      case TomatoRipeness.red:
        return 'Fully Ripe (Red)';
    }
  }
  
  /// Get voice-friendly summary for TTS
  String toVoiceText() {
    String daysText = estimatedDaysToRipe == 0 
        ? 'ready to sell now' 
        : estimatedDaysToRipe == 1 
            ? 'will be ripe in 1 day'
            : 'will be ripe in $estimatedDaysToRipe days';
    
    String colorText = '';
    if (redPercentage > 50) {
      colorText = 'mostly red';
    } else if (greenPercentage > 50) {
      colorText = 'mostly green';
    } else {
      colorText = 'mixed colors';
    }
    
    return 'This tomato is $colorText and $daysText. ${_getShortAdvice()}';
  }
  
  /// Get short advice for voice
  String _getShortAdvice() {
    switch (ripeness) {
      case TomatoRipeness.green:
        return 'Keep it at room temperature for best ripening.';
      case TomatoRipeness.breaker:
      case TomatoRipeness.turning:
        return 'Good for shipping to distant markets.';
      case TomatoRipeness.pink:
        return 'Sell to nearby markets soon.';
      case TomatoRipeness.lightRed:
      case TomatoRipeness.red:
        return 'Sell today for best price!';
    }
  }
  
  /// Get emoji for ripeness stage
  String get ripenessEmoji {
    switch (ripeness) {
      case TomatoRipeness.green:
        return '🟢';
      case TomatoRipeness.breaker:
      case TomatoRipeness.turning:
        return '🟡';
      case TomatoRipeness.pink:
        return '🟠';
      case TomatoRipeness.lightRed:
      case TomatoRipeness.red:
        return '🔴';
    }
  }

  Map<String, dynamic> toMap() => {
    'ripeness': ripeness.name,
    'ripenessScore': ripenessScore,
    'redPercentage': redPercentage,
    'greenPercentage': greenPercentage,
    'yellowPercentage': yellowPercentage,
    'estimatedDaysToRipe': estimatedDaysToRipe,
    'recommendation': recommendation,
    'colorDistribution': colorDistribution,
  };
}

class TomatoColorAnalyzer {
  /// Analyze tomato ripeness from image bytes
  static TomatoAnalysisResult analyze(Uint8List imageBytes) {
    final image = img.decodeImage(imageBytes);
    if (image == null) {
      return _createDefaultResult();
    }

    // Resize for faster processing
    final resized = img.copyResize(image, width: 150, height: 150);
    
    // Analyze colors
    final colorStats = _analyzeColors(resized);
    
    // Determine ripeness based on color distribution
    final ripeness = _determineRipeness(colorStats);
    final ripenessScore = _calculateRipenessScore(colorStats);
    final daysToRipe = _estimateDaysToRipe(ripeness);
    final recommendation = _getRecommendation(ripeness, ripenessScore);

    return TomatoAnalysisResult(
      ripeness: ripeness,
      ripenessScore: ripenessScore,
      redPercentage: colorStats['red']!,
      greenPercentage: colorStats['green']!,
      yellowPercentage: colorStats['yellow']!,
      estimatedDaysToRipe: daysToRipe,
      recommendation: recommendation,
      colorDistribution: colorStats,
    );
  }

  /// Analyze color distribution using HSV color space
  static Map<String, double> _analyzeColors(img.Image image) {
    int redPixels = 0;
    int greenPixels = 0;
    int yellowPixels = 0;
    int orangePixels = 0;
    int totalPixels = 0;

    for (int y = 0; y < image.height; y++) {
      for (int x = 0; x < image.width; x++) {
        final pixel = image.getPixel(x, y);
        final r = pixel.r.toInt();
        final g = pixel.g.toInt();
        final b = pixel.b.toInt();

        // Convert RGB to HSV for better color analysis
        final hsv = _rgbToHsv(r, g, b);
        final hue = hsv['h']!;
        final saturation = hsv['s']!;
        final value = hsv['v']!;

        // Skip very dark or very light pixels (background/highlights)
        if (value < 0.15 || value > 0.95 || saturation < 0.2) {
          continue;
        }

        totalPixels++;

        // Classify pixel color based on HSV
        // Red: hue 0-15 or 345-360
        // Orange: hue 15-40
        // Yellow: hue 40-70
        // Green: hue 70-150
        
        if ((hue >= 0 && hue <= 15) || (hue >= 345 && hue <= 360)) {
          // Red
          if (saturation > 0.4 && value > 0.3) {
            redPixels++;
          }
        } else if (hue > 15 && hue <= 40) {
          // Orange (transitional)
          orangePixels++;
        } else if (hue > 40 && hue <= 70) {
          // Yellow
          yellowPixels++;
        } else if (hue > 70 && hue <= 150) {
          // Green
          if (saturation > 0.3) {
            greenPixels++;
          }
        }
      }
    }

    if (totalPixels == 0) totalPixels = 1;

    return {
      'red': (redPixels / totalPixels) * 100,
      'orange': (orangePixels / totalPixels) * 100,
      'yellow': (yellowPixels / totalPixels) * 100,
      'green': (greenPixels / totalPixels) * 100,
      'totalAnalyzed': totalPixels.toDouble(),
    };
  }

  /// Convert RGB to HSV
  static Map<String, double> _rgbToHsv(int r, int g, int b) {
    double rd = r / 255.0;
    double gd = g / 255.0;
    double bd = b / 255.0;

    double maxVal = max(rd, max(gd, bd));
    double minVal = min(rd, min(gd, bd));
    double diff = maxVal - minVal;

    double h = 0;
    double s = maxVal == 0 ? 0 : diff / maxVal;
    double v = maxVal;

    if (diff != 0) {
      if (maxVal == rd) {
        h = 60 * (((gd - bd) / diff) % 6);
      } else if (maxVal == gd) {
        h = 60 * (((bd - rd) / diff) + 2);
      } else {
        h = 60 * (((rd - gd) / diff) + 4);
      }
    }

    if (h < 0) h += 360;

    return {'h': h, 's': s, 'v': v};
  }

  /// Determine ripeness stage based on color percentages
  static TomatoRipeness _determineRipeness(Map<String, double> colors) {
    final red = colors['red']! + colors['orange']! * 0.5;
    final green = colors['green']!;

    // Calculate red-to-green ratio
    final totalColored = red + green + colors['yellow']!;
    if (totalColored < 5) return TomatoRipeness.green; // Not enough color data

    final redRatio = red / totalColored;

    if (redRatio >= 0.90) {
      return TomatoRipeness.red;
    } else if (redRatio >= 0.70) {
      return TomatoRipeness.lightRed;
    } else if (redRatio >= 0.50) {
      return TomatoRipeness.pink;
    } else if (redRatio >= 0.30) {
      return TomatoRipeness.turning;
    } else if (redRatio >= 0.10) {
      return TomatoRipeness.breaker;
    } else {
      return TomatoRipeness.green;
    }
  }

  /// Calculate ripeness score (0-100)
  static double _calculateRipenessScore(Map<String, double> colors) {
    final red = colors['red']! + colors['orange']! * 0.7;
    final green = colors['green']!;
    final yellow = colors['yellow']!;

    // Weight: red = high ripeness, yellow = medium, green = low
    final totalColored = red + green + yellow;
    if (totalColored < 5) return 10.0;

    // Score based on red dominance
    double score = (red / totalColored) * 100;
    
    // Bonus for no green remaining
    if (green < 5) score = min(100, score + 10);
    
    return score.clamp(0.0, 100.0);
  }

  /// Estimate days until fully ripe
  static int _estimateDaysToRipe(TomatoRipeness ripeness) {
    switch (ripeness) {
      case TomatoRipeness.green:
        return 7; // 5-7 days
      case TomatoRipeness.breaker:
        return 5; // 4-5 days
      case TomatoRipeness.turning:
        return 3; // 2-3 days
      case TomatoRipeness.pink:
        return 2; // 1-2 days
      case TomatoRipeness.lightRed:
        return 1; // <1 day
      case TomatoRipeness.red:
        return 0; // Ready now
    }
  }

  /// Get recommendation based on ripeness
  static String _getRecommendation(TomatoRipeness ripeness, double score) {
    switch (ripeness) {
      case TomatoRipeness.green:
        return 'Store at room temperature (18-21°C) away from direct sunlight. Not ready for sale - wait 5-7 days.';
      case TomatoRipeness.breaker:
        return 'Beginning to ripen. Store at room temperature. Will be ready in 4-5 days. Good for long transport.';
      case TomatoRipeness.turning:
        return 'Ripening well. Can sell to distant markets. Ready in 2-3 days for local consumption.';
      case TomatoRipeness.pink:
        return 'Good ripeness for nearby markets. Will be fully ripe in 1-2 days. Handle with care.';
      case TomatoRipeness.lightRed:
        return 'Nearly ripe. Sell immediately to local markets. Best consumed within 1-2 days.';
      case TomatoRipeness.red:
        return 'Fully ripe! Sell today for best price. Refrigerate if not selling immediately. Peak freshness now.';
    }
  }

  static TomatoAnalysisResult _createDefaultResult() {
    return TomatoAnalysisResult(
      ripeness: TomatoRipeness.green,
      ripenessScore: 0,
      redPercentage: 0,
      greenPercentage: 100,
      yellowPercentage: 0,
      estimatedDaysToRipe: 7,
      recommendation: 'Unable to analyze image',
      colorDistribution: {'red': 0, 'green': 100, 'yellow': 0, 'orange': 0},
    );
  }
}

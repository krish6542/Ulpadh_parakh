/// Model representing a scanned produce item with quality and market data
class ProduceItem {
  final String name;
  final String? variety;
  final int freshnessScore; // 0-100
  final int predictedShelfLife; // in days  
  final int? estimatedShelfLife; // alias for predictedShelfLife
  final double currentMarketPrice; // ₹/kg
  final double? currentPrice; // alias for currentMarketPrice
  final double futureMarketPrice; // ₹/kg (predicted after shelf life)
  final double? predictedPriceChange; // percentage change
  final double storageCost; // ₹/kg per day
  final String? demandLevel;
  final DateTime? captureTime;
  final String? ripenessLevel; // 'ripe', 'semi-ripe', 'unripe' for fruits/veggies

  const ProduceItem({
    required this.name,
    this.variety,
    required this.freshnessScore,
    int? predictedShelfLife,
    int? estimatedShelfLife,
    double? currentMarketPrice,
    double? currentPrice,
    double? futureMarketPrice,
    double? predictedPriceChange,
    double? storageCost,
    this.demandLevel,
    this.captureTime,
    this.ripenessLevel,
  })  : predictedShelfLife = predictedShelfLife ?? estimatedShelfLife ?? 3,
        estimatedShelfLife = estimatedShelfLife ?? predictedShelfLife ?? 3,
        currentMarketPrice = currentMarketPrice ?? currentPrice ?? 10.0,
        currentPrice = currentPrice ?? currentMarketPrice ?? 10.0,
        futureMarketPrice = futureMarketPrice ?? (currentMarketPrice ?? currentPrice ?? 10.0) * (1 + (predictedPriceChange ?? 0) / 100),
        predictedPriceChange = predictedPriceChange,
        storageCost = storageCost ?? 1.0;

  /// Calculate the freshness label for display
  String get freshnessLabel {
    if (freshnessScore >= 90) return 'Excellent';
    if (freshnessScore >= 75) return 'Fresh';
    if (freshnessScore >= 50) return 'Good';
    if (freshnessScore >= 25) return 'Fair';
    return 'Poor';
  }

  /// Get price trend description
  String get priceTrend {
    final diff = futureMarketPrice - currentMarketPrice;
    if (diff > 2) return 'Rising ↑';
    if (diff < -2) return 'Falling ↓';
    return 'Stable →';
  }

  /// Get ripeness-based recommendation (especially for tomatoes)
  String get ripenessRecommendation {
    if (ripenessLevel == 'over-ripe') {
      return '⚠️ URGENT SELL - Too ripe! Sell to nearby vendor immediately';
    } else if (ripenessLevel == 'ripe') {
      return 'SELL NOW - Fully ripe, best time to sell';
    } else if (ripenessLevel == 'semi-ripe') {
      return 'HOLD - Semi-ripe, wait 2-3 days for best price';
    } else if (ripenessLevel == 'unripe') {
      return 'HARVEST SOON - Still green, will be ready in 5-7 days';
    }
    // Default based on freshness
    if (freshnessScore >= 90) return 'SELL NOW';
    if (freshnessScore >= 60) return 'HOLD';
    return 'STORE';
  }

  /// Get ripeness emoji indicator
  String get ripenessEmoji {
    if (ripenessLevel == 'over-ripe') return '⚠️';
    if (ripenessLevel == 'ripe') return '🔴';
    if (ripenessLevel == 'semi-ripe') return '🟠';
    if (ripenessLevel == 'unripe') return '🟢';
    return '⚪';
  }
}


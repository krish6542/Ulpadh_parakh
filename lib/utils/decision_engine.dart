import '../models/produce_item.dart';

/// Decision result containing recommendation and reasoning
class DecisionResult {
  final String recommendation; // "STORE", "SELL", or "PROCESS"
  final double profitGain;
  final String reasoning;
  final List<String> factors;

  const DecisionResult({
    required this.recommendation,
    required this.profitGain,
    required this.reasoning,
    required this.factors,
  });

  bool get isStore => recommendation == 'STORE';
  bool get isSell => recommendation == 'SELL';
  bool get isProcess => recommendation == 'PROCESS';
}

/// Core Decision Engine for Ulpadh Parakh
/// 
/// Analyzes produce data and provides recommendations based on freshness score:
/// - 90%+ → STORE (still ripening, wait for optimal time)
/// - 70-89% → SELL NOW (optimal selling time)
/// - 60-69% → SELL IMMEDIATELY to local vendor (urgent)
/// - Below 60% → Too ripe, suggest processed products
class DecisionEngine {
  // Thresholds for decision making
  static const double _minProfitGainThreshold = 500.0; // ₹500 minimum profit
  static const int _assumedQuantityKg = 100; // Assume 100kg batch

  /// Main decision function based on freshness score
  /// 
  /// New Logic (priority order):
  /// 1. First check explicit ripeness level if available
  /// 2. Then use freshness score-based decision:
  ///    - 90%+ : STORE - still ripening, store for optimal maturity
  ///    - 70-89% : SELL NOW - optimal selling window
  ///    - 60-69% : SELL IMMEDIATELY - urgent, contact local vendor
  ///    - Below 60% : TOO RIPE - suggest alternative forms (jams, sauces, etc.)
  static DecisionResult getRecommendation(ProduceItem item) {
    // Calculate potential profit from storing
    final priceGain = (item.futureMarketPrice - item.currentMarketPrice) * _assumedQuantityKg;
    final totalStorageCost = item.storageCost * item.predictedShelfLife * _assumedQuantityKg;
    final profitGain = priceGain - totalStorageCost;

    // Collect decision factors for explanation
    final factors = <String>[];

    // Check explicit ripeness level first (for labeled produce like tomatoes)
    if (item.ripenessLevel != null) {
      factors.add('${item.ripenessEmoji} Ripeness: ${item.ripenessLevel}');
      
      if (item.ripenessLevel == 'over-ripe') {
        // Over-ripe - suggest alternative uses
        return DecisionResult(
          recommendation: 'PROCESS',
          profitGain: profitGain,
          reasoning: '⚠️ Your ${item.name} is over-ripe! Consider processing into jams, sauces, ketchup, or dried products. '
              'You can also sell to food processing units or juice vendors at reduced rates.',
          factors: ['⚠️ Over-ripe - Best for processing into value-added products', 
                   '💡 Options: Tomato paste, ketchup, dried tomatoes, juices',
                   ...factors],
        );
      } else if (item.ripenessLevel == 'ripe') {
        // Fully ripe - SELL NOW
        return DecisionResult(
          recommendation: 'SELL',
          profitGain: profitGain,
          reasoning: '🔴 Your ${item.name} is fully ripe! Sell now for the best quality and price. '
              'Waiting longer will reduce freshness and value.',
          factors: ['🔴 Fully ripe - optimal selling time', ...factors],
        );
      } else if (item.ripenessLevel == 'semi-ripe') {
        // Semi-ripe - HOLD (wait 2-3 days)
        return DecisionResult(
          recommendation: 'STORE',
          profitGain: profitGain,
          reasoning: '🟠 Your ${item.name} is semi-ripe. Hold for 2-3 days for optimal ripeness. '
              'Prices may also improve as it reaches peak quality.',
          factors: ['🟠 Semi-ripe - wait 2-3 days for peak ripeness', ...factors],
        );
      } else if (item.ripenessLevel == 'unripe') {
        // Unripe/Green - HARVEST SOON (will be ready in 5-7 days)
        return DecisionResult(
          recommendation: 'STORE',
          profitGain: profitGain,
          reasoning: '🟢 Your ${item.name} is still green/unripe. Store and wait 5-7 days for harvest. '
              'It will ripen naturally and fetch better prices when ready.',
          factors: ['🟢 Unripe - needs 5-7 more days to ripen', ...factors],
        );
      }
    }

    // ============================================
    // FRESHNESS SCORE BASED DECISION LOGIC
    // ============================================
    final freshness = item.freshnessScore;
    factors.add('📊 Freshness Score: $freshness%');

    // 90%+ : STORE - still ripening, excellent quality for storage
    if (freshness >= 90) {
      factors.add('✅ High freshness - ideal for storage and ripening');
      factors.add('📈 Price trend: ₹${item.currentMarketPrice}/kg → ₹${item.futureMarketPrice}/kg');
      factors.add('📦 Storage cost: ₹${totalStorageCost.toStringAsFixed(0)} for ${item.predictedShelfLife} days');
      
      return DecisionResult(
        recommendation: 'STORE',
        profitGain: profitGain,
        reasoning: '🟢 Your ${item.name} has excellent freshness (${freshness}%)! Store for ${item.predictedShelfLife} days '
            'to let it ripen perfectly. It will fetch the best price at peak maturity.',
        factors: factors,
      );
    }
    
    // 70-89% : SELL NOW - optimal selling window
    if (freshness >= 70) {
      factors.add('✅ Good freshness - optimal for selling now');
      factors.add('💰 Current market price: ₹${item.currentMarketPrice}/kg');
      
      return DecisionResult(
        recommendation: 'SELL',
        profitGain: profitGain,
        reasoning: '🟡 Your ${item.name} is at optimal freshness (${freshness}%) for selling! '
            'This is the best time to sell for maximum value. Contact buyers now.',
        factors: factors,
      );
    }
    
    // 60-69% : SELL IMMEDIATELY - urgent, contact local vendor
    if (freshness >= 60) {
      factors.add('⚠️ Moderate freshness - sell immediately to local vendor');
      factors.add('⏰ Time sensitive - quality declining rapidly');
      factors.add('📞 Contact nearby vendors or mandis urgently');
      
      return DecisionResult(
        recommendation: 'SELL',
        profitGain: profitGain,
        reasoning: '🟠 URGENT: Your ${item.name} freshness is at ${freshness}%. Sell immediately to a local vendor! '
            'Waiting further will cause significant quality loss and price reduction.',
        factors: factors,
      );
    }
    
    // Below 60% : TOO RIPE - suggest processed products
    factors.add('❌ Low freshness - not suitable for regular sale');
    factors.add('💡 Best option: Sell for processing or make value-added products');
    factors.add('🏭 Options: Food processing units, juice vendors, pickle makers');
    
    return DecisionResult(
      recommendation: 'PROCESS',
      profitGain: profitGain,
      reasoning: '⚠️ Your ${item.name} freshness is low (${freshness}%). Regular sale is not recommended. '
          'Consider selling to food processing units for jams, sauces, ketchup, dried products, '
          'or juice vendors. You can also process at home for value-added products.',
      factors: factors,
    );
  }

  /// Calculate immediate sell value
  static double getImmediateSellValue(ProduceItem item) {
    return item.currentMarketPrice * _assumedQuantityKg;
  }

  /// Calculate future sell value (after storage)
  static double getFutureSellValue(ProduceItem item) {
    final revenue = item.futureMarketPrice * _assumedQuantityKg;
    final storageCost = item.storageCost * item.predictedShelfLife * _assumedQuantityKg;
    return revenue - storageCost;
  }
}

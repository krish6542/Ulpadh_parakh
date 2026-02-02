import 'dart:math';
import '../models/produce_item.dart';

/// Mock Data Service - Simulates ML Detection with Varied Results
/// 
/// NOTE: This provides varied mock results until a real ML model is integrated.
/// For accurate detection, you need to:
/// 1. Train a TFLite model on tomato freshness dataset
/// 2. Export as .tflite file
/// 3. Place in assets/models/
/// 4. Integrate with VisionService
class MockDataService {
  static final Random _random = Random();

  /// Simulates produce analysis - NOW WITH VARIED RESULTS!
  /// Each scan gives different freshness scores to simulate real detection
  static Future<ProduceItem> analyzeProduce({String? imagePath}) async {
    // Simulate processing delay (network + ML inference)
    await Future.delayed(const Duration(milliseconds: 1500));

    // Generate VARIED results each time based on "simulated detection"
    // This mimics what a real ML model would do
    
    final allProduceOptions = [
      // Fresh Tomatoes (STORE recommendation)
      ProduceItem(
        name: 'Tomato',
        freshnessScore: 85 + _random.nextInt(15), // 85-99%
        predictedShelfLife: 5 + _random.nextInt(3), // 5-7 days
        currentMarketPrice: 8 + _random.nextDouble() * 4, // ₹8-12/kg
        futureMarketPrice: 14 + _random.nextDouble() * 6, // ₹14-20/kg
        storageCost: 0.8 + _random.nextDouble() * 0.4, // ₹0.8-1.2/day
      ),
      // Medium Fresh Tomatoes (could go either way)
      ProduceItem(
        name: 'Tomato',
        freshnessScore: 60 + _random.nextInt(20), // 60-79%
        predictedShelfLife: 3 + _random.nextInt(2), // 3-4 days
        currentMarketPrice: 10 + _random.nextDouble() * 5, // ₹10-15/kg
        futureMarketPrice: 12 + _random.nextDouble() * 4, // ₹12-16/kg
        storageCost: 1.0 + _random.nextDouble() * 0.5, // ₹1.0-1.5/day
      ),
      // Overripe Tomatoes (SELL NOW recommendation)
      ProduceItem(
        name: 'Tomato',
        freshnessScore: 30 + _random.nextInt(25), // 30-54%
        predictedShelfLife: 1 + _random.nextInt(2), // 1-2 days
        currentMarketPrice: 6 + _random.nextDouble() * 4, // ₹6-10/kg
        futureMarketPrice: 4 + _random.nextDouble() * 3, // ₹4-7/kg (drops!)
        storageCost: 1.5 + _random.nextDouble() * 0.5, // ₹1.5-2/day
      ),
      // Rotten/Bad Tomatoes (SELL IMMEDIATELY or DISCARD)
      ProduceItem(
        name: 'Tomato',
        freshnessScore: 10 + _random.nextInt(20), // 10-29%
        predictedShelfLife: 0 + _random.nextInt(1), // 0-1 days
        currentMarketPrice: 3 + _random.nextDouble() * 3, // ₹3-6/kg
        futureMarketPrice: 1 + _random.nextDouble() * 2, // ₹1-3/kg
        storageCost: 2.0,
      ),
    ];

    // Pick a random scenario (weighted towards medium-fresh for realism)
    final weights = [25, 40, 25, 10]; // % chance for each category
    int totalWeight = weights.reduce((a, b) => a + b);
    int randomValue = _random.nextInt(totalWeight);
    int selectedIndex = 0;
    int cumulative = 0;
    
    for (int i = 0; i < weights.length; i++) {
      cumulative += weights[i];
      if (randomValue < cumulative) {
        selectedIndex = i;
        break;
      }
    }

    return allProduceOptions[selectedIndex];
  }

  /// Get varied results for other produce types
  static Future<ProduceItem> analyzeProduceRandom() async {
    await Future.delayed(const Duration(milliseconds: 1500));

    final produceOptions = [
      // Potato varieties
      ProduceItem(
        name: 'Potato',
        freshnessScore: 70 + _random.nextInt(30),
        predictedShelfLife: 10 + _random.nextInt(10),
        currentMarketPrice: 12 + _random.nextDouble() * 8,
        futureMarketPrice: 18 + _random.nextDouble() * 10,
        storageCost: 0.3 + _random.nextDouble() * 0.3,
      ),
      // Onion varieties
      ProduceItem(
        name: 'Onion',
        freshnessScore: 65 + _random.nextInt(35),
        predictedShelfLife: 8 + _random.nextInt(12),
        currentMarketPrice: 15 + _random.nextDouble() * 10,
        futureMarketPrice: 20 + _random.nextDouble() * 15,
        storageCost: 0.5 + _random.nextDouble() * 0.3,
      ),
      // Mango varieties
      ProduceItem(
        name: 'Mango',
        freshnessScore: 40 + _random.nextInt(50),
        predictedShelfLife: 2 + _random.nextInt(5),
        currentMarketPrice: 50 + _random.nextDouble() * 30,
        futureMarketPrice: 45 + _random.nextDouble() * 25,
        storageCost: 2 + _random.nextDouble() * 2,
      ),
      // Banana varieties
      ProduceItem(
        name: 'Banana',
        freshnessScore: 50 + _random.nextInt(45),
        predictedShelfLife: 2 + _random.nextInt(4),
        currentMarketPrice: 20 + _random.nextDouble() * 15,
        futureMarketPrice: 25 + _random.nextDouble() * 10,
        storageCost: 1 + _random.nextDouble() * 1,
      ),
    ];

    return produceOptions[_random.nextInt(produceOptions.length)];
  }
  
  /// Get market price for a specific produce type
  static Future<double> getMarketPrice(String produceType) async {
    final basePrices = {
      'Tomato': 10.0,
      'Potato': 15.0,
      'Onion': 18.0,
      'Mango': 60.0,
      'Banana': 25.0,
      'Apple': 80.0,
      'Orange': 45.0,
      'Grape': 70.0,
      'Lemon': 35.0,
      'Carrot': 25.0,
      'Cabbage': 20.0,
      'Cucumber': 18.0,
      'Pepper': 30.0,
      'Eggplant': 22.0,
      'Pear': 55.0,
      'Watermelon': 15.0,
      'Papaya': 35.0,
      'Pineapple': 40.0,
      'Strawberry': 150.0,
      'Guava': 40.0,
      'Pomegranate': 90.0,
      'Avocado': 120.0,
      'Coconut': 30.0,
      'Ginger': 80.0,
      'Garlic': 100.0,
    };
    
    final basePrice = basePrices[produceType] ?? 20.0;
    // Add some variation
    return basePrice + _random.nextDouble() * (basePrice * 0.3);
  }
  
  /// Get price trend for a produce type
  static Future<double> getPriceTrend(String produceType) async {
    // Return a percentage change (-20% to +30%)
    return -20 + _random.nextDouble() * 50;
  }
}

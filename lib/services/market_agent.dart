import 'dart:math';
import 'package:intl/intl.dart';

/// AI Market Agent Service
/// Simulates advanced market intelligence and price prediction
class MarketAgentService {
  static final Random _random = Random();
  
  // Base prices for different crops (avg ₹/kg)
  static final Map<String, double> _basePrices = {
    'tomato': 20.0,
    'onion': 25.0,
    'potato': 18.0,
    'wheat': 22.0,
    'rice': 30.0,
    'soybean': 45.0,
    'cotton': 60.0,
  };

  // District modifiers (some places are more expensive)
  static final Map<String, double> _districtModifiers = {
    'pune': 1.1,
    'nashik': 0.9, // Hub for onions/grapes
    'nagpur': 1.0,
    'mumbai': 1.4, // City premium
    'delhi': 1.3,
  };

  /// Get AI detailed market insight
  static Future<MarketInsight> getMarketInsight(String crop, String district) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));

    final cleanCrop = crop.toLowerCase().trim();
    final cleanDistrict = district.toLowerCase().trim();
    
    // Calculate base logic
    double base = _basePrices[cleanCrop] ?? 20.0;
    double modifier = _districtModifiers[cleanDistrict] ?? 1.0;
    
    // Add daily volatility (Random seeded by date for consistency throughout the day)
    final dateSeed = DateTime.now().day * 100 + DateTime.now().month;
    final dayRandom = Random(dateSeed + cleanCrop.codeUnitAt(0));
    final volatility = 0.8 + (dayRandom.nextDouble() * 0.4); // 0.8x to 1.2x
    
    double currentPrice = base * modifier * volatility;
    
    // Calculate Trend
    final yesterdayPrice = currentPrice * (0.95 + dayRandom.nextDouble() * 0.1);
    double change = currentPrice - yesterdayPrice;
    String trend = change > 0.5 ? 'rising' : (change < -0.5 ? 'falling' : 'stable');
    
    // Future Prediction (Next 7 days)
    List<double> forecast = [];
    double tempPrice = currentPrice;
    for (int i = 0; i < 7; i++) {
      // Random walk
      tempPrice = tempPrice * (0.98 + _random.nextDouble() * 0.04);
      forecast.add(tempPrice);
    }
    
    // Best nearby market logic
    String bestMarket = "Local Mandi";
    if (cleanDistrict == 'pune') bestMarket = "Gultekdi Market Yard";
    if (cleanDistrict == 'nashik') bestMarket = "Lasalgaon Mandi";

    return MarketInsight(
      cropName: crop,
      district: district,
      currentPrice: currentPrice,
      trend: trend,
      changePercent: ((change / yesterdayPrice) * 100),
      forecast: forecast,
      bestNearbyMarket: bestMarket,
      confidenceScore: 0.85 + (_random.nextDouble() * 0.1), // 85-95% confidence
    );
  }
}

class MarketInsight {
  final String cropName;
  final String district;
  final double currentPrice;
  final String trend; // rising, falling, stable
  final double changePercent;
  final List<double> forecast; // 7 days
  final String bestNearbyMarket;
  final double confidenceScore;

  MarketInsight({
    required this.cropName,
    required this.district,
    required this.currentPrice,
    required this.trend,
    required this.changePercent,
    required this.forecast,
    required this.bestNearbyMarket,
    required this.confidenceScore,
  });
}

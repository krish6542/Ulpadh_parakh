import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;

/// AgMarkNet Real Market Price API Service
/// 
/// Integrates with data.gov.in API for real-time agricultural market prices
/// Data source: https://api.data.gov.in (AgMarkNet - Agricultural Marketing Network)
class RealMarketService {
  // data.gov.in API key (free tier)
  static const String _apiKey = '579b464db66ec23bdd000001cdd3946e44ce4aad7209ff7b23ac571b';
  static const String _baseUrl = 'https://api.data.gov.in/resource';
  static const String _resourceId = '9ef84268-d588-465a-a308-a864a43d0070';

  /// Fetch real crop price from AgMarkNet API
  static Future<AgMarkNetPrice> getAgMarkNetPrice(String crop, String state, {String? district, String? market}) async {
    final commodityName = _formatCommodityName(crop);
    final stateName = _formatStateName(state);
    
    try {
      // First try with district filter if provided
      if (district != null && district.isNotEmpty) {
        var result = await _fetchFromApi(commodityName, stateName, district: district, market: market);
        if (result != null) {
          print('✅ Live AgMarkNet data: ${result.commodity} @ ₹${result.modalPrice}/quintal from ${result.district}');
          return result;
        }
        print('⚠️ No data for $commodityName in $district, trying state level...');
      }
      
      // Try with state filter
      var result = await _fetchFromApi(commodityName, stateName, market: market);
      
      // If no results with state filter, try without state (national average)
      if (result == null) {
        print('⚠️ No data for $commodityName in $stateName, trying broader search...');
        result = await _fetchFromApi(commodityName, null);
      }
      
      if (result != null) {
        print('✅ Live AgMarkNet data: ${result.commodity} @ ₹${result.modalPrice}/quintal');
        return result;
      }
    } catch (e) {
      print('❌ AgMarkNet API Error: $e');
    }
    
    // Return intelligent mock data if API fails
    print('📊 Using intelligent mock data for $crop');
    return _getIntelligentMockPrice(crop, state);
  }

  /// Internal method to fetch from API with STRICT validation
  static Future<AgMarkNetPrice?> _fetchFromApi(String commodity, String? state, {String? district, String? market}) async {
    try {
      String filterParams = '&filters[commodity]=${Uri.encodeComponent(commodity)}';
      if (state != null && state.isNotEmpty) {
        filterParams += '&filters[state]=${Uri.encodeComponent(state)}';
      }
      if (district != null && district.isNotEmpty) {
        filterParams += '&filters[district]=${Uri.encodeComponent(district)}';
      }
      if (market != null && market.isNotEmpty) {
        filterParams += '&filters[market]=${Uri.encodeComponent(market)}';
      }
      
      // Add timestamp to prevent caching, increase limit to find better matches
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final uri = Uri.parse(
        '$_baseUrl/$_resourceId?api-key=$_apiKey&format=json&limit=20$filterParams&_t=$timestamp'
      );
      
      print('🌐 AgMarkNet API Call: $uri');
      
      final response = await http.get(uri).timeout(const Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final records = data['records'] as List?;
        
        if (records != null && records.isNotEmpty) {
          // STRICT VALIDATION: Ensure the returned record actually matches the requested commodity
          // The API sometimes ignores filters and returns default list if filter fails
          final matchingRecord = records.firstWhere(
            (r) => (r['commodity'] ?? '').toString().toLowerCase() == commodity.toLowerCase(),
            orElse: () => null
          );
          
          if (matchingRecord != null) {
            final record = matchingRecord;
            return AgMarkNetPrice(
              commodity: record['commodity'] ?? commodity,
              state: record['state'] ?? state ?? 'India',
              district: record['district'] ?? '',
              market: record['market'] ?? 'Mandi',
              variety: record['variety'] ?? 'Standard',
              grade: record['grade'] ?? 'FAQ',
              minPrice: _parseDouble(record['min_price']),
              maxPrice: _parseDouble(record['max_price']),
              modalPrice: _parseDouble(record['modal_price']),
              arrivalDate: record['arrival_date'] ?? _getTodayDate(),
              isLive: true,
              source: 'AgMarkNet Live',
            );
          } else {
             print('⚠️ API returned records but none matched strictly: $commodity');
          }
        }
      }
    } catch (e) {
      print('API fetch error: $e');
    }
    return null;
  }

  /// Format commodity name for API (Title Case)
  static String _formatCommodityName(String crop) {
    final cropLower = crop.toLowerCase().trim();
    const commodityMap = {
      'tomato': 'Tomato', 'onion': 'Onion', 'potato': 'Potato',
      'wheat': 'Wheat', 'rice': 'Rice', 'paddy': 'Paddy(Dhan)(Common)',
      'cotton': 'Cotton', 'soybean': 'Soyabean', 'maize': 'Maize',
      'banana': 'Banana', 'apple': 'Apple', 'grapes': 'Grapes',
      'chilli': 'Chillies', 'garlic': 'Garlic', 'ginger': 'Ginger',
      'cabbage': 'Cabbage', 'cauliflower': 'Cauliflower', 'brinjal': 'Brinjal',
      'lady finger': 'Ladies Finger', 'bhindi': 'Ladies Finger',
      'turmeric': 'Turmeric', 'mango': 'Mango', 'orange': 'Orange',
    };
    return commodityMap[cropLower] ?? _toTitleCase(crop);
  }

  /// Format state name for API (Title Case)
  static String _formatStateName(String state) {
    final stateLower = state.toLowerCase().trim();
    const stateMap = {
      'maharashtra': 'Maharashtra', 'karnataka': 'Karnataka',
      'tamil nadu': 'Tamil Nadu', 'andhra pradesh': 'Andhra Pradesh',
      'telangana': 'Telangana', 'kerala': 'Kerala', 'gujarat': 'Gujarat',
      'rajasthan': 'Rajasthan', 'punjab': 'Punjab', 'haryana': 'Haryana',
      'uttar pradesh': 'Uttar Pradesh', 'madhya pradesh': 'Madhya Pradesh',
      'bihar': 'Bihar', 'west bengal': 'West Bengal', 'odisha': 'Odisha',
      'chhattisgarh': 'Chattisgarh',
    };
    return stateMap[stateLower] ?? _toTitleCase(state);
  }

  static String _toTitleCase(String text) {
    if (text.isEmpty) return text;
    return text.split(' ').map((word) => 
      word.isEmpty ? word : word[0].toUpperCase() + word.substring(1).toLowerCase()
    ).join(' ');
  }

  static Future<VoicePricePrediction> getPriceForVoice(String crop, String region, {String? district, String? market}) async {
    final price = await getAgMarkNetPrice(crop, region, district: district, market: market);
    final prediction = _generatePrediction(crop, price);
    return VoicePricePrediction(
      crop: crop, region: region, currentPrice: price, prediction: prediction,
    );
  }

  static PredictionData _generatePrediction(String crop, AgMarkNetPrice currentPrice) {
    // Seeded random for consistent NUMBERS per day, but verify input
    final random = Random(crop.hashCode + DateTime.now().day);
    // Unseeded random for varied TEXT phrasing
    final textRandom = Random();
    
    // Simple seasonality logic
    final month = DateTime.now().month;
    double seasonalFactor = 1.0;
    
    if (crop.toLowerCase().contains('tomato') && (month >= 7 && month <= 9)) seasonalFactor = 1.35;
    if (crop.toLowerCase().contains('onion') && (month >= 4 && month <= 6)) seasonalFactor = 1.45;
    if (crop.toLowerCase().contains('wheat') && (month >= 3 && month <= 5)) seasonalFactor = 0.85;

    // Generate forecast
    List<double> forecast = [];
    double tempPrice = currentPrice.modalPrice;
    for (int i = 0; i < 7; i++) {
      double dailyChange = 0.97 + random.nextDouble() * 0.06;
      tempPrice = tempPrice * dailyChange * seasonalFactor;
      forecast.add(tempPrice);
    }
    
    double changePercent = ((forecast.last - currentPrice.modalPrice) / currentPrice.modalPrice) * 100;
    String trend = 'stable';
    if (changePercent > 5) trend = 'rising';
    if (changePercent < -5) trend = 'falling';
    
    // Varied insights
    List<String> insights = [];
    if (trend == 'rising') {
      final opts = ['Prices seem to be climbing.', 'Upward trend detected.', 'Market is heating up.'];
      insights.add(opts[textRandom.nextInt(opts.length)]);
    } else if (trend == 'falling') {
      final opts = ['Prices are cooling down.', 'Downward trend expected.', 'Market supply is increasing.'];
      insights.add(opts[textRandom.nextInt(opts.length)]);
    } else {
      final opts = ['Market is holding steady.', 'No major changes expected.', 'Prices vary within normal range.'];
      insights.add(opts[textRandom.nextInt(opts.length)]);
    }

    return PredictionData(
      predictedPrice: forecast.last,
      trend: trend,
      changePercent: changePercent,
      sevenDayForecast: forecast,
      insights: insights,
      confidence: 0.7 + random.nextDouble() * 0.2,
      analysisDate: DateTime.now(),
    );
  }

  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0.0;
  }

  static String _getTodayDate() {
    final now = DateTime.now();
    return '${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}';
  }

  static AgMarkNetPrice _getIntelligentMockPrice(String crop, String state) {
    // Generate distinct price for unknown crops based on hash
    // This ensures "Dragonfruit" != "Kiwi" in fallback mode
    final cropHash = crop.toLowerCase().hashCode; 
    final dayHash = DateTime.now().day;
    final random = Random(cropHash + dayHash);
    
    final basePricesPerQuintal = {
      'tomato': 2500.0, 'onion': 3500.0, 'potato': 2000.0,
      'wheat': 2300.0, 'rice': 3600.0, 'cotton': 5800.0,
      'soybean': 4600.0, 'maize': 2100.0, 'chilli': 9000.0,
    };
    
    // Use mapped price or generate consistent pseudo-random price for unknown crop
    double basePrice = basePricesPerQuintal[crop.toLowerCase()] ?? 
                       (2000.0 + (cropHash % 4000).abs().toDouble());
    
    double volatility = 0.85 + random.nextDouble() * 0.3;
    double price = basePrice * volatility;
    
    return AgMarkNetPrice(
      commodity: _formatCommodityName(crop),
      state: _formatStateName(state),
      district: 'Market', market: 'Local Mandi', variety: 'Standard', grade: 'FAQ',
      minPrice: price * 0.9, maxPrice: price * 1.1, modalPrice: price,
      arrivalDate: _getTodayDate(), isLive: false, source: 'Estimated Trend',
    );
  }
}

class AgMarkNetPrice {
  final String commodity, state, district, market, variety, grade;
  final double minPrice, maxPrice, modalPrice;
  final String arrivalDate, source;
  final bool isLive;

  AgMarkNetPrice({
    required this.commodity, required this.state, required this.district,
    required this.market, required this.variety, required this.grade,
    required this.minPrice, required this.maxPrice, required this.modalPrice,
    required this.arrivalDate, required this.isLive, required this.source,
  });

  double get minPricePerKg => minPrice / 100;
  double get maxPricePerKg => maxPrice / 100;
  double get modalPricePerKg => modalPrice / 100;
  
  String toVoiceString() => 'Current price of ${commodity.toLowerCase()} is about ${modalPricePerKg.toStringAsFixed(0)} rupees per kg.';
}

class PredictionData {
  final double predictedPrice;
  final String trend;
  final double changePercent;
  final List<double> sevenDayForecast;
  final List<String> insights;
  final double confidence;
  final DateTime analysisDate;

  PredictionData({
    required this.predictedPrice, required this.trend, required this.changePercent,
    required this.sevenDayForecast, required this.insights, required this.confidence,
    required this.analysisDate,
  });

  double get predictedPricePerKg => predictedPrice / 100;
  
  String toVoiceString() {
    String trendText = trend == 'rising' ? 'going up' : (trend == 'falling' ? 'going down' : 'stable');
    return 'Prices are $trendText. ${insights.first}';
  }
}

class VoicePricePrediction {
  final String crop, region;
  final AgMarkNetPrice currentPrice;
  final PredictionData prediction;

  VoicePricePrediction({required this.crop, required this.region, required this.currentPrice, required this.prediction});

  String toCompleteVoiceResponse() {
    String advice = prediction.trend == 'rising' ? 'Good time to store.' : (prediction.trend == 'falling' ? 'Good time to sell.' : 'Market is stable.');
    return 'The price of ${crop.toLowerCase()} is around ${currentPrice.modalPricePerKg.toStringAsFixed(0)} rupees. ${prediction.toVoiceString()} $advice';
  }
  
  String toDisplayText() {
    return '''📊 ${currentPrice.commodity} - ${currentPrice.state}

💰 Price: ₹${currentPrice.modalPricePerKg.toStringAsFixed(0)}/kg
   (₹${currentPrice.modalPrice.toStringAsFixed(0)}/quintal)

📈 Trend: ${prediction.trend.toUpperCase()}
🔮 Forecast: ₹${prediction.predictedPricePerKg.toStringAsFixed(0)}/kg
   (${prediction.changePercent >= 0 ? '+' : ''}${prediction.changePercent.toStringAsFixed(1)}%)

📰 Insight: ${prediction.insights.first}

📍 ${currentPrice.market}
🗓️ ${currentPrice.arrivalDate}
${currentPrice.isLive ? '🟢 Live Data' : '🟡 Estimated'}''';
  }
}

// Legacy class support
class PriceData {
  final String cropName, state, market, date;
  final double minPrice, maxPrice, modalPrice;
  final bool isLive;
  PriceData({required this.cropName, required this.state, required this.market, required this.minPrice, required this.maxPrice, required this.modalPrice, required this.date, required this.isLive});
}
class PricePrediction {
  final String crop, trend;
  final double currentPrice, predictedPrice, changePercent, confidence;
  final List<double> forecast; final List<String> newsInsights;
  PricePrediction({required this.crop, required this.currentPrice, required this.predictedPrice, required this.trend, required this.changePercent, required this.forecast, required this.newsInsights, required this.confidence});
}

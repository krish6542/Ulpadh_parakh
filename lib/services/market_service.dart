import 'dart:convert';
import 'package:http/http.dart' as http;

/// Market Service - Fetches prices from FastAPI backend
/// 
/// API Endpoint: http://localhost:8000/api/price
/// Fallback: Uses hardcoded cached data when offline
class MarketService {
  static const String _baseUrl = 'http://localhost:8000';
  static const Duration _timeout = Duration(seconds: 5);

  // Fallback cached prices (Hackathon Fix: when API is down)
  static const Map<String, Map<String, dynamic>> _fallbackPrices = {
    'tomato': {
      'crop': 'Tomato',
      'district': 'Pune',
      'min_price': 8.0,
      'max_price': 18.0,
      'modal_price': 12.0,
      'unit': 'Rs/Kg',
      'market': 'Pune',
      'date': '2026-01-29',
    },
    'potato': {
      'crop': 'Potato',
      'district': 'Pune',
      'min_price': 12.0,
      'max_price': 22.0,
      'modal_price': 16.0,
      'unit': 'Rs/Kg',
      'market': 'Pune',
      'date': '2026-01-29',
    },
    'onion': {
      'crop': 'Onion',
      'district': 'Pune',
      'min_price': 15.0,
      'max_price': 28.0,
      'modal_price': 20.0,
      'unit': 'Rs/Kg',
      'market': 'Pune',
      'date': '2026-01-29',
    },
  };

  /// Fetch current market price for a crop
  /// Returns modal_price or fallback if API fails
  static Future<MarketPriceResult> getPrice({
    required String crop,
    String district = 'Pune',
  }) async {
    try {
      final uri = Uri.parse('$_baseUrl/api/price')
          .replace(queryParameters: {'crop': crop, 'district': district});

      final response = await http.get(uri).timeout(_timeout);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return MarketPriceResult(
          crop: data['crop'] ?? crop,
          district: data['district'] ?? district,
          minPrice: (data['min_price'] ?? 0).toDouble(),
          maxPrice: (data['max_price'] ?? 0).toDouble(),
          modalPrice: (data['modal_price'] ?? 0).toDouble(),
          isLive: true,
          source: 'Agmarknet',
        );
      }
    } catch (e) {
      print('MarketService: API failed, using fallback - $e');
    }

    // Fallback to cached data
    return _getFallbackPrice(crop, district);
  }

  /// Get fallback price from hardcoded data
  static MarketPriceResult _getFallbackPrice(String crop, String district) {
    final key = crop.toLowerCase();
    final data = _fallbackPrices[key] ?? _fallbackPrices['tomato']!;

    return MarketPriceResult(
      crop: data['crop'] as String,
      district: district,
      minPrice: (data['min_price'] as num).toDouble(),
      maxPrice: (data['max_price'] as num).toDouble(),
      modalPrice: (data['modal_price'] as num).toDouble(),
      isLive: false,
      source: 'Cached',
    );
  }

  /// Check if API is reachable
  static Future<bool> checkConnection() async {
    try {
      final response = await http
          .get(Uri.parse('$_baseUrl/health'))
          .timeout(const Duration(seconds: 2));
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  /// Get price prediction (simple heuristic)
  /// TODO: Replace with actual ML-based price prediction
  static double predictFuturePrice(double currentPrice, int daysAhead) {
    // Simple seasonal adjustment (+10% in 5 days for tomatoes)
    const growthRate = 0.02; // 2% per day average
    return currentPrice * (1 + growthRate * daysAhead);
  }
}

/// Market price result class
class MarketPriceResult {
  final String crop;
  final String district;
  final double minPrice;
  final double maxPrice;
  final double modalPrice;
  final bool isLive;
  final String source;

  const MarketPriceResult({
    required this.crop,
    required this.district,
    required this.minPrice,
    required this.maxPrice,
    required this.modalPrice,
    required this.isLive,
    required this.source,
  });

  String get priceRange => '₹${minPrice.toStringAsFixed(0)} - ₹${maxPrice.toStringAsFixed(0)}/kg';
  String get displayPrice => '₹${modalPrice.toStringAsFixed(0)}/kg';
}

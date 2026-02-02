/// Voice Command Parser for Fasal-Parakh
/// 
/// Advanced NLP-like parsing for agricultural voice commands
/// Supports English, Hindi, and regional language keywords
library;

/// Parsed voice command result
class VoiceCommand {
  final VoiceIntent intent;
  final String? crop;
  final String? state;
  final String? district;
  final String? market;
  final String rawText;
  final double confidence;
  
  VoiceCommand({
    required this.intent,
    this.crop,
    this.state,
    this.district,
    this.market,
    required this.rawText,
    this.confidence = 1.0,
  });
  
  bool get hasCrop => crop != null && crop!.isNotEmpty;
  bool get hasLocation => state != null || district != null || market != null;
  
  @override
  String toString() => 'VoiceCommand(intent: $intent, crop: $crop, state: $state, district: $district)';
}

/// Voice command intents
enum VoiceIntent {
  priceQuery,      // "What is the price of tomato?"
  sellAdvice,      // "Should I sell onion today?"
  storeAdvice,     // "Should I store potato?"
  predictPrice,    // "What will be tomato price next week?"
  comparePrices,   // "Compare prices in Pune and Nashik"
  nearbyMarket,    // "Find nearby mandi"
  help,            // "Help" or "What can you do?"
  greeting,        // "Hello" or "Hi"
  unknown,         // Couldn't understand
}

class VoiceCommandParser {
  // Crop keywords with Hindi/regional variations
  static const Map<String, List<String>> _cropKeywords = {
    'tomato': ['tomato', 'tamatar', 'tomatoe', 'tomatos', 'tamater', 'टमाटर'],
    'onion': ['onion', 'pyaz', 'pyaaz', 'kanda', 'kandha', 'प्याज', 'कांदा'],
    'potato': ['potato', 'aloo', 'aaloo', 'batata', 'potatoes', 'आलू', 'बटाटा'],
    'wheat': ['wheat', 'gehu', 'gehun', 'गेहूं', 'गहू'],
    'rice': ['rice', 'chawal', 'chaval', 'dhan', 'paddy', 'चावल', 'धान'],
    'apple': ['apple', 'seb', 'sev', 'apples', 'सेब'],
    'banana': ['banana', 'kela', 'kele', 'bananas', 'केला'],
    'grapes': ['grapes', 'grape', 'angur', 'angoor', 'drakshe', 'अंगूर', 'द्राक्षे'],
    'cotton': ['cotton', 'kapas', 'rui', 'कपास', 'रुई'],
    'soybean': ['soybean', 'soya', 'soyabean', 'सोयाबीन'],
    'garlic': ['garlic', 'lahsun', 'lasun', 'लहसुन'],
    'ginger': ['ginger', 'adrak', 'adrakh', 'अदरक'],
    'cabbage': ['cabbage', 'patta gobhi', 'pattagobhi', 'kobi', 'पत्ता गोभी', 'कोबी'],
    'cauliflower': ['cauliflower', 'gobhi', 'phool gobhi', 'फूल गोभी'],
    'carrot': ['carrot', 'gajar', 'गाजर'],
    'chilli': ['chilli', 'chili', 'mirch', 'mirchi', 'green chilli', 'red chilli', 'मिर्च'],
    'mango': ['mango', 'aam', 'amba', 'आम'],
    'orange': ['orange', 'santra', 'narangi', 'mosambi', 'संतरा', 'नारंगी'],
    'lemon': ['lemon', 'nimbu', 'nimbo', 'lime', 'नींबू'],
    'peas': ['peas', 'matar', 'mattar', 'मटर'],
    'brinjal': ['brinjal', 'baingan', 'eggplant', 'बैंगन'],
    'cucumber': ['cucumber', 'kheera', 'kakdi', 'खीरा'],
    'ladyfinger': ['ladyfinger', 'bhindi', 'okra', 'lady finger', 'भिंडी'],
    'spinach': ['spinach', 'palak', 'पालक'],
    'coriander': ['coriander', 'dhania', 'dhaniya', 'धनिया'],
    'turmeric': ['turmeric', 'haldi', 'हल्दी'],
    'cumin': ['cumin', 'jeera', 'zeera', 'जीरा'],
    'mustard': ['mustard', 'sarson', 'rai', 'सरसों'],
    'groundnut': ['groundnut', 'peanut', 'moongfali', 'मूंगफली'],
    'sugarcane': ['sugarcane', 'ganna', 'oos', 'गन्ना'],
    'coconut': ['coconut', 'nariyal', 'नारियल'],
    'papaya': ['papaya', 'papita', 'पपीता'],
    'watermelon': ['watermelon', 'tarbooz', 'तरबूज'],
    'pomegranate': ['pomegranate', 'anar', 'dalimb', 'अनार'],
    'guava': ['guava', 'amrud', 'peru', 'अमरूद'],
  };

  // State name mappings
  static const Map<String, List<String>> _stateKeywords = {
    'Maharashtra': ['maharashtra', 'mh', 'महाराष्ट्र'],
    'Karnataka': ['karnataka', 'kt', 'कर्नाटक'],
    'Tamil Nadu': ['tamil nadu', 'tamilnadu', 'tn', 'तमिलनाडु'],
    'Gujarat': ['gujarat', 'gj', 'गुजरात'],
    'Punjab': ['punjab', 'pb', 'पंजाब'],
    'Uttar Pradesh': ['uttar pradesh', 'up', 'उत्तर प्रदेश'],
    'Madhya Pradesh': ['madhya pradesh', 'mp', 'मध्य प्रदेश'],
    'Rajasthan': ['rajasthan', 'rj', 'राजस्थान'],
    'Haryana': ['haryana', 'hr', 'हरियाणा'],
    'Andhra Pradesh': ['andhra pradesh', 'ap', 'आंध्र प्रदेश'],
    'Telangana': ['telangana', 'ts', 'तेलंगाना'],
    'Kerala': ['kerala', 'kl', 'केरल'],
    'West Bengal': ['west bengal', 'wb', 'पश्चिम बंगाल'],
    'Bihar': ['bihar', 'br', 'बिहार'],
    'Odisha': ['odisha', 'orissa', 'or', 'ओडिशा'],
    'Chhattisgarh': ['chhattisgarh', 'chattisgarh', 'cg', 'छत्तीसगढ़'],
    'Jharkhand': ['jharkhand', 'jh', 'झारखंड'],
    'Assam': ['assam', 'as', 'असम'],
    'Himachal Pradesh': ['himachal pradesh', 'himachal', 'hp', 'हिमाचल प्रदेश'],
    'Uttarakhand': ['uttarakhand', 'uk', 'उत्तराखंड'],
    'Goa': ['goa', 'गोवा'],
  };

  // District/city mappings  
  static const Map<String, String> _districtToState = {
    // Maharashtra
    'pune': 'Maharashtra', 'mumbai': 'Maharashtra', 'nashik': 'Maharashtra',
    'nagpur': 'Maharashtra', 'kolhapur': 'Maharashtra', 'solapur': 'Maharashtra',
    'aurangabad': 'Maharashtra', 'ahmednagar': 'Maharashtra', 'satara': 'Maharashtra',
    'sangli': 'Maharashtra', 'jalgaon': 'Maharashtra', 'dhule': 'Maharashtra',
    // Karnataka
    'bangalore': 'Karnataka', 'bengaluru': 'Karnataka', 'mysore': 'Karnataka',
    'hubli': 'Karnataka', 'belgaum': 'Karnataka', 'davangere': 'Karnataka',
    'bellary': 'Karnataka', 'mangalore': 'Karnataka', 'shimoga': 'Karnataka',
    // Tamil Nadu
    'chennai': 'Tamil Nadu', 'coimbatore': 'Tamil Nadu', 'madurai': 'Tamil Nadu',
    'salem': 'Tamil Nadu', 'trichy': 'Tamil Nadu', 'tirunelveli': 'Tamil Nadu',
    // Gujarat
    'ahmedabad': 'Gujarat', 'surat': 'Gujarat', 'rajkot': 'Gujarat',
    'vadodara': 'Gujarat', 'jamnagar': 'Gujarat', 'bhavnagar': 'Gujarat',
    // Punjab
    'ludhiana': 'Punjab', 'amritsar': 'Punjab', 'jalandhar': 'Punjab',
    'patiala': 'Punjab', 'bathinda': 'Punjab', 'mohali': 'Punjab',
    // UP
    'lucknow': 'Uttar Pradesh', 'kanpur': 'Uttar Pradesh', 'varanasi': 'Uttar Pradesh',
    'allahabad': 'Uttar Pradesh', 'agra': 'Uttar Pradesh', 'meerut': 'Uttar Pradesh',
    'noida': 'Uttar Pradesh', 'ghaziabad': 'Uttar Pradesh',
    // MP
    'bhopal': 'Madhya Pradesh', 'indore': 'Madhya Pradesh', 'jabalpur': 'Madhya Pradesh',
    'gwalior': 'Madhya Pradesh', 'ujjain': 'Madhya Pradesh',
    // Rajasthan
    'jaipur': 'Rajasthan', 'jodhpur': 'Rajasthan', 'udaipur': 'Rajasthan',
    'kota': 'Rajasthan', 'ajmer': 'Rajasthan', 'bikaner': 'Rajasthan',
    // Haryana
    'gurgaon': 'Haryana', 'gurugram': 'Haryana', 'faridabad': 'Haryana',
    'karnal': 'Haryana', 'ambala': 'Haryana', 'hisar': 'Haryana',
    // Telangana
    'hyderabad': 'Telangana', 'warangal': 'Telangana', 'karimnagar': 'Telangana',
    'nizamabad': 'Telangana', 'khammam': 'Telangana',
    // Andhra Pradesh
    'visakhapatnam': 'Andhra Pradesh', 'vijayawada': 'Andhra Pradesh',
    'guntur': 'Andhra Pradesh', 'tirupati': 'Andhra Pradesh',
    // Kerala
    'kochi': 'Kerala', 'thiruvananthapuram': 'Kerala', 'kozhikode': 'Kerala',
    'thrissur': 'Kerala', 'kottayam': 'Kerala',
    // West Bengal
    'kolkata': 'West Bengal', 'howrah': 'West Bengal', 'durgapur': 'West Bengal',
    'siliguri': 'West Bengal',
    // Bihar
    'patna': 'Bihar', 'muzaffarpur': 'Bihar', 'gaya': 'Bihar', 'bhagalpur': 'Bihar',
    // Odisha
    'bhubaneswar': 'Odisha', 'cuttack': 'Odisha', 'rourkela': 'Odisha',
  };

  // Intent keywords
  static const Map<VoiceIntent, List<String>> _intentKeywords = {
    VoiceIntent.priceQuery: [
      'price', 'rate', 'bhav', 'daam', 'dam', 'cost', 'kitna', 'kya hai',
      'how much', 'what is', 'tell me', 'today', 'current', 'aaj ka',
      'क्या है', 'कितना', 'भाव', 'दाम', 'रेट'
    ],
    VoiceIntent.sellAdvice: [
      'sell', 'bech', 'bechna', 'should i sell', 'selling', 'bikri',
      'बेचना', 'बेचूं', 'बिक्री'
    ],
    VoiceIntent.storeAdvice: [
      'store', 'storage', 'rakhna', 'rakh', 'godown', 'warehouse', 'keep',
      'स्टोर', 'रखना', 'गोदाम'
    ],
    VoiceIntent.predictPrice: [
      'predict', 'forecast', 'next week', 'tomorrow', 'future', 'agle hafte',
      'kal', 'aane wale', 'coming days', 'trend', 'prediction',
      'भविष्य', 'अगले हफ्ते', 'कल'
    ],
    VoiceIntent.comparePrices: [
      'compare', 'comparison', 'difference', 'tulna', 'versus', 'vs',
      'तुलना', 'फर्क'
    ],
    VoiceIntent.nearbyMarket: [
      'nearby', 'near me', 'closest', 'paas', 'nazdeek', 'mandi',
      'पास', 'नजदीक', 'मंडी'
    ],
    VoiceIntent.help: [
      'help', 'madad', 'sahayata', 'what can you do', 'kya kar sakte',
      'मदद', 'सहायता'
    ],
    VoiceIntent.greeting: [
      'hello', 'hi', 'namaste', 'namaskar', 'good morning', 'good evening',
      'नमस्ते', 'नमस्कार'
    ],
  };

  /// Parse a voice command string into structured command
  static VoiceCommand parse(String text, {String? defaultState}) {
    final lower = text.toLowerCase().trim();
    
    // Extract components
    final crop = _extractCrop(lower);
    final district = _extractDistrict(lower);
    final state = _extractState(lower) ?? 
                  (district != null ? _districtToState[district.toLowerCase()] : null) ??
                  defaultState;
    final market = _extractMarket(lower);
    final intent = _determineIntent(lower, crop);
    
    // Calculate confidence based on matches
    double confidence = 0.5;
    if (crop != null) confidence += 0.3;
    if (state != null) confidence += 0.1;
    if (intent != VoiceIntent.unknown) confidence += 0.1;
    
    return VoiceCommand(
      intent: intent,
      crop: crop,
      state: state,
      district: district,
      market: market,
      rawText: text,
      confidence: confidence.clamp(0.0, 1.0),
    );
  }

  /// Extract crop name from text
  static String? _extractCrop(String text) {
    for (final entry in _cropKeywords.entries) {
      for (final keyword in entry.value) {
        // Use word boundary matching for better accuracy
        final regex = RegExp(r'\b' + RegExp.escape(keyword) + r'\b', caseSensitive: false);
        if (regex.hasMatch(text)) {
          return entry.key;
        }
      }
    }
    return null;
  }

  /// Extract state from text
  static String? _extractState(String text) {
    for (final entry in _stateKeywords.entries) {
      for (final keyword in entry.value) {
        if (text.contains(keyword.toLowerCase())) {
          return entry.key;
        }
      }
    }
    return null;
  }

  /// Extract district from text
  static String? _extractDistrict(String text) {
    for (final district in _districtToState.keys) {
      if (text.contains(district.toLowerCase())) {
        // Return with proper capitalization
        return district[0].toUpperCase() + district.substring(1);
      }
    }
    return null;
  }

  /// Extract market name from text
  static String? _extractMarket(String text) {
    // Look for patterns like "X APMC", "X Mandi", "X Market"
    final patterns = [
      RegExp(r'(\w+)\s*(apmc|mandi|market|bazaar|bazar)', caseSensitive: false),
      RegExp(r'(apmc|mandi|market|bazaar|bazar)\s+(\w+)', caseSensitive: false),
    ];
    
    for (final pattern in patterns) {
      final match = pattern.firstMatch(text);
      if (match != null) {
        return match.group(0)?.trim();
      }
    }
    return null;
  }

  /// Determine the intent of the command
  static VoiceIntent _determineIntent(String text, String? crop) {
    // Score each intent
    Map<VoiceIntent, int> scores = {};
    
    for (final entry in _intentKeywords.entries) {
      int score = 0;
      for (final keyword in entry.value) {
        if (text.contains(keyword.toLowerCase())) {
          score += keyword.length; // Longer matches = more confidence
        }
      }
      if (score > 0) scores[entry.key] = score;
    }
    
    // If we found a crop but no clear intent, assume price query
    if (scores.isEmpty && crop != null) {
      return VoiceIntent.priceQuery;
    }
    
    // Return highest scoring intent
    if (scores.isNotEmpty) {
      final sorted = scores.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));
      return sorted.first.key;
    }
    
    return VoiceIntent.unknown;
  }

  /// Get state name from district
  static String? getStateFromDistrict(String district) {
    return _districtToState[district.toLowerCase()];
  }

  /// Get all supported crops
  static List<String> get supportedCrops => _cropKeywords.keys.toList();
  
  /// Get all supported states
  static List<String> get supportedStates => _stateKeywords.keys.toList();
}

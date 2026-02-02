import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:flutter_tts/flutter_tts.dart';
import '../logic/state_provider.dart';
import '../services/real_market_api.dart';
import '../services/voice_command_parser.dart';

/// Voice Bot Screen - AgMarkNet API powered voice assistant
/// 
/// Features:
/// - Real speech recognition using speech_to_text
/// - Text-to-speech response using flutter_tts
/// - AgMarkNet API integration for live mandi prices
/// - Advanced voice command parsing with Hindi/regional support
/// - 7-day price prediction with seasonal analysis
class VoiceBotScreen extends StatefulWidget {
  const VoiceBotScreen({super.key});

  @override
  State<VoiceBotScreen> createState() => _VoiceBotScreenState();
}

class _VoiceBotScreenState extends State<VoiceBotScreen> with SingleTickerProviderStateMixin {
  // Speech recognition
  final stt.SpeechToText _speech = stt.SpeechToText();
  bool _speechEnabled = false;
  bool _isListening = false;
  
  // Text-to-speech
  final FlutterTts _tts = FlutterTts();
  bool _isSpeaking = false;
  
  // State
  String _spokenText = '';
  String _responseText = '';
  bool _isLoading = false;
  String _selectedState = 'Maharashtra';
  String _selectedDistrict = '';
  String _selectedMarket = '';
  String _selectedLanguage = 'en_IN'; // Default to Indian English
  
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  // Available states for selection (use from parser)
  List<String> get _states => VoiceCommandParser.supportedStates;
  
  // Supported languages
  final Map<String, String> _languages = {
    'en_IN': 'English',
    'hi_IN': 'हिंदी',
    'mr_IN': 'मराठी',
    'ta_IN': 'தமிழ்',
    'te_IN': 'తెలుగు',
    'kn_IN': 'ಕನ್ನಡ',
    'gu_IN': 'ગુજરાતી',
    'pa_IN': 'ਪੰਜਾਬੀ',
  };

  @override
  void initState() {
    super.initState();
    _initSpeech();
    _initTts();
    _loadUserState();
    
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  void _loadUserState() {
    final appState = context.read<AppState>();
    final userDistrict = appState.currentUser?.district ?? '';
    
    // Check if user's location matches any state in our list
    // The district field might contain a state name or district name
    for (var state in _states) {
      if (userDistrict.toLowerCase().contains(state.toLowerCase()) ||
          state.toLowerCase().contains(userDistrict.toLowerCase())) {
        _selectedState = state;
        return;
      }
    }
    
    // Default to Maharashtra if no match found
    _selectedState = 'Maharashtra';
  }

  /// Initialize speech recognition
  Future<void> _initSpeech() async {
    try {
      _speechEnabled = await _speech.initialize(
        onStatus: (status) {
          if (status == 'done' || status == 'notListening') {
            setState(() => _isListening = false);
            _pulseController.stop();
            // Process what was spoken
            if (_spokenText.isNotEmpty) {
              _processVoiceCommand(_spokenText);
            }
          }
        },
        onError: (error) {
          setState(() {
            _isListening = false;
            _responseText = '❌ Speech error: ${error.errorMsg}. Please try again.';
          });
          _pulseController.stop();
        },
      );
    } catch (e) {
      print('Speech init error: $e');
    }
    setState(() {});
  }

  /// Initialize text-to-speech
  Future<void> _initTts() async {
    await _tts.setLanguage('en-IN'); // Indian English
    await _tts.setSpeechRate(0.45); // Slower for clarity
    await _tts.setVolume(1.0);
    await _tts.setPitch(1.0);
    
    _tts.setStartHandler(() => setState(() => _isSpeaking = true));
    _tts.setCompletionHandler(() => setState(() => _isSpeaking = false));
  }

  /// Start listening to voice
  Future<void> _startListening() async {
    if (!_speechEnabled) {
      setState(() => _responseText = '❌ Speech recognition not available.\nPlease check microphone permissions in app settings.');
      return;
    }
    
    // Stop any ongoing speech
    if (_isSpeaking) await _tts.stop();
    
    setState(() {
      _isListening = true;
      _spokenText = '';
      _responseText = '🎤 Listening... Speak now!\n\nSay something like:\n"What is the price of tomato?"\n"Onion rate in Maharashtra"';
    });
    _pulseController.repeat(reverse: true);

    await _speech.listen(
      onResult: (result) {
        setState(() {
          _spokenText = result.recognizedWords;
        });
      },
      listenFor: const Duration(seconds: 15),
      pauseFor: const Duration(seconds: 4),
      localeId: 'en_IN', // Indian English
    );
  }

  /// Stop listening
  Future<void> _stopListening() async {
    await _speech.stop();
    setState(() => _isListening = false);
    _pulseController.stop();
  }

  /// Speak the response
  Future<void> _speak(String text) async {
    // Clean text for speech (remove emojis and formatting)
    final cleanText = text
        .replaceAll(RegExp(r'[📊💰📈🔮📰💡🍅🥔🧅🌾🟢🟡📍🕐📉❌🎤✅⚠️🔄🤖]'), '')
        .replaceAll('\n\n', '. ')
        .replaceAll('\n', '. ')
        .replaceAll('  ', ' ')
        .replaceAll('Min:', 'Minimum')
        .replaceAll('Max:', 'Maximum')
        .replaceAll('/kg', ' per kg')
        .replaceAll('₹', 'Rupees ');
    await _tts.speak(cleanText);
  }

  /// Process the voice command using advanced parser
  Future<void> _processVoiceCommand(String text) async {
    // Use the advanced voice command parser
    final command = VoiceCommandParser.parse(text, defaultState: _selectedState);
    
    // Update selected state/district if detected
    if (command.state != null) {
      setState(() => _selectedState = command.state!);
    }
    if (command.district != null) {
      setState(() => _selectedDistrict = command.district!);
    }
    if (command.market != null) {
      setState(() => _selectedMarket = command.market!);
    }
    
    // Handle different intents
    switch (command.intent) {
      case VoiceIntent.priceQuery:
      case VoiceIntent.predictPrice:
        if (command.hasCrop) {
          await _fetchAgMarkNetPrice(
            command.crop!, 
            command.state ?? _selectedState,
            district: command.district,
            market: command.market,
          );
        } else {
          await _showCropNotDetected();
        }
        break;
        
      case VoiceIntent.sellAdvice:
        if (command.hasCrop) {
          await _fetchSellAdvice(command.crop!, command.state ?? _selectedState);
        } else {
          await _showCropNotDetected();
        }
        break;
        
      case VoiceIntent.storeAdvice:
        if (command.hasCrop) {
          await _fetchStoreAdvice(command.crop!, command.state ?? _selectedState);
        } else {
          await _showCropNotDetected();
        }
        break;
        
      case VoiceIntent.help:
        await _showHelp();
        break;
        
      case VoiceIntent.greeting:
        await _showGreeting();
        break;
        
      case VoiceIntent.comparePrices:
      case VoiceIntent.nearbyMarket:
        await _showFeatureComingSoon();
        break;
        
      case VoiceIntent.unknown:
      default:
        // Try price query if crop was detected but intent unclear
        if (command.hasCrop) {
          await _fetchAgMarkNetPrice(
            command.crop!, 
            command.state ?? _selectedState,
            district: command.district,
            market: command.market,
          );
        } else {
          await _showCropNotDetected();
        }
        break;
    }
  }

  /// Show crop not detected message
  Future<void> _showCropNotDetected() async {
    final cropList = VoiceCommandParser.supportedCrops.take(10).join(', ');
    final response = '''❌ I didn't catch the crop name.

You said: "$_spokenText"

Try saying:
• "टमाटर का भाव बताओ" (Tomato price)
• "प्याज कितने में है" (Onion rate)  
• "Potato price in Pune"
• "What is the rate of wheat?"

Supported: $cropList, and more...''';
    setState(() => _responseText = response);
    await _speak("I didn't catch the crop name. Try asking: What is the price of tomato? or say tamatar ka bhav.");
  }

  /// Show help message
  Future<void> _showHelp() async {
    final helpText = '''🤖 Fasal Parakh Voice Assistant

I can help you with:

📊 Check mandi prices
   "टमाटर का भाव क्या है?"
   "Onion price in Maharashtra"

📈 Price predictions
   "What will be tomato price next week?"

💡 Sell/Store advice
   "Should I sell onion today?"
   "Potato store करूं या बेचूं?"

🗣️ Supported languages:
   English, Hindi, Marathi, Gujarati, Telugu, Tamil, Kannada, Punjabi

🌾 35+ crops supported including:
   Tomato, Onion, Potato, Wheat, Rice, Mango, Banana, Cotton, and more!''';
    setState(() => _responseText = helpText);
    await _speak('I can help you check mandi prices, predict future prices, and give sell or store advice. Just say the crop name in English or Hindi. For example: tamatar ka bhav, or onion price today.');
  }

  /// Show greeting response
  Future<void> _showGreeting() async {
    final hour = DateTime.now().hour;
    String greeting = 'Hello';
    if (hour < 12) greeting = 'Good morning';
    else if (hour < 17) greeting = 'Good afternoon';
    else greeting = 'Good evening';
    
    final userName = context.read<AppState>().userName;
    final response = '''$greeting, $userName! 🙏

I'm your Fasal Parakh assistant.

Ask me about:
• Mandi prices (भाव)
• Price predictions (अनुमान)
• Sell/Store advice (बेचें/रखें)

Try saying: "Tomato ka bhav" or "Onion price"''';
    setState(() => _responseText = response);
    await _speak('$greeting $userName! I am your Fasal Parakh assistant. Ask me about mandi prices by saying the crop name. For example: tomato ka bhav, or onion price.');
  }

  /// Show feature coming soon
  Future<void> _showFeatureComingSoon() async {
    final response = '''🚧 Feature Coming Soon!

This feature is under development.

For now, try:
• "Price of tomato"
• "Onion rate in Pune"
• "Wheat bhav Maharashtra"''';
    setState(() => _responseText = response);
    await _speak('This feature is coming soon. For now, you can ask me about crop prices.');
  }

  /// Fetch sell advice
  Future<void> _fetchSellAdvice(String crop, String state) async {
    setState(() {
      _isLoading = true;
      _responseText = '🔄 Analyzing market for $crop...';
    });

    try {
      final voiceData = await RealMarketService.getPriceForVoice(crop, state);
      final trend = voiceData.prediction.trend;
      final change = voiceData.prediction.changePercent;
      
      String advice;
      String emoji;
      if (trend == 'falling' || change < -3) {
        advice = 'SELL NOW! Prices are falling.';
        emoji = '🔴';
      } else if (trend == 'rising' || change > 5) {
        advice = 'HOLD for better prices. Market is rising.';
        emoji = '🟢';
      } else {
        advice = 'Market is stable. You can sell or wait.';
        emoji = '🟡';
      }
      
      final response = '''$emoji Sell Advice for ${crop.toUpperCase()}

Current Price: ₹${voiceData.currentPrice.modalPricePerKg.toStringAsFixed(0)}/kg
Trend: ${trend.toUpperCase()} (${change >= 0 ? '+' : ''}${change.toStringAsFixed(1)}%)

💡 Recommendation: $advice

${voiceData.prediction.insights.first}''';
      
      setState(() => _responseText = response);
      await _speak('For $crop, the current price is ${voiceData.currentPrice.modalPricePerKg.toStringAsFixed(0)} rupees per kg. $advice');
    } catch (e) {
      setState(() => _responseText = '❌ Could not analyze market. Please try again.');
      await _speak('Could not analyze market. Please try again.');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  /// Fetch store advice
  Future<void> _fetchStoreAdvice(String crop, String state) async {
    setState(() {
      _isLoading = true;
      _responseText = '🔄 Analyzing storage potential for $crop...';
    });

    try {
      final voiceData = await RealMarketService.getPriceForVoice(crop, state);
      final trend = voiceData.prediction.trend;
      final change = voiceData.prediction.changePercent;
      
      // Check if crop is storable
      final storableCrops = ['onion', 'potato', 'wheat', 'rice', 'cotton', 'soybean', 'garlic', 'turmeric'];
      final isStorable = storableCrops.contains(crop.toLowerCase());
      
      String advice;
      String emoji;
      if (!isStorable) {
        advice = 'NOT RECOMMENDED - $crop is perishable. Sell fresh.';
        emoji = '⚠️';
      } else if (trend == 'rising' || change > 5) {
        advice = 'STORE - Prices are rising. Good storage potential.';
        emoji = '🟢';
      } else if (trend == 'falling' || change < -3) {
        advice = 'SELL NOW - Prices are falling. Storage may cause loss.';
        emoji = '🔴';
      } else {
        advice = 'Storage optional. Market is stable.';
        emoji = '🟡';
      }
      
      final response = '''$emoji Storage Advice for ${crop.toUpperCase()}

Current Price: ₹${voiceData.currentPrice.modalPricePerKg.toStringAsFixed(0)}/kg
7-Day Forecast: ₹${voiceData.prediction.predictedPricePerKg.toStringAsFixed(0)}/kg

💡 Recommendation: $advice

${isStorable ? '✅ This crop can be stored for 2-4 weeks.' : '⚠️ This crop should be sold within 3-5 days.'}''';
      
      setState(() => _responseText = response);
      await _speak('For $crop, $advice');
    } catch (e) {
      setState(() => _responseText = '❌ Could not analyze storage potential. Please try again.');
      await _speak('Could not analyze storage potential. Please try again.');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  /// Fetch price from AgMarkNet API
  Future<void> _fetchAgMarkNetPrice(String crop, String state, {String? district, String? market}) async {
    String locationInfo = state;
    if (district != null) locationInfo = '$district, $state';
    if (market != null) locationInfo = '$market in $locationInfo';
    
    setState(() {
      _isLoading = true;
      _responseText = '🔄 Fetching live mandi prices for $crop in $locationInfo...';
    });

    try {
      // Get price with prediction from AgMarkNet
      // Pass district for more specific results
      final voiceData = await RealMarketService.getPriceForVoice(
        crop, 
        state,
        district: district,
        market: market,
      );
      
      // Set visual response
      setState(() => _responseText = voiceData.toDisplayText());
      
      // Speak the response
      await _speak(voiceData.toCompleteVoiceResponse());

      // Cache the price
      context.read<AppState>().cachePrice(crop, voiceData.currentPrice.modalPricePerKg);
    } catch (e) {
      final errorMsg = '❌ Could not fetch prices. Please check your internet connection and try again.';
      setState(() => _responseText = errorMsg);
      await _speak('Could not fetch prices. Please check your internet connection and try again.');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _speech.stop();
    _tts.stop();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userName = context.read<AppState>().userName;
    
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1B5E20), Color(0xFF2E7D32), Color(0xFF388E3C)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildTopBar(),
              const SizedBox(height: 10),
              _buildStateSelector(),
              const SizedBox(height: 10),
              _buildGreeting(userName),
              const SizedBox(height: 30),
              _buildMicButton(),
              const SizedBox(height: 15),
              if (_spokenText.isNotEmpty)
                _buildSpokenText(),
              const SizedBox(height: 10),
              Expanded(child: _buildResponseArea()),
              _buildQuickActions(),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 45, height: 45,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_back, color: Colors.white, size: 22),
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: _speechEnabled ? Colors.green.shade800 : Colors.red.shade800,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withOpacity(0.3)),
            ),
            child: Row(
              children: [
                Icon(
                  _speechEnabled ? Icons.mic : Icons.mic_off,
                  color: Colors.white, size: 18,
                ),
                const SizedBox(width: 6),
                Text(
                  _speechEnabled ? 'Voice Ready' : 'Voice Off',
                  style: GoogleFonts.poppins(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStateSelector() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            const Icon(Icons.location_on, color: Colors.white70, size: 20),
            const SizedBox(width: 10),
            Text('State:', style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13)),
            const SizedBox(width: 8),
            Expanded(
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedState,
                  dropdownColor: const Color(0xFF2E7D32),
                  style: GoogleFonts.poppins(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500),
                  icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
                  isExpanded: true,
                  items: _states.map((state) => DropdownMenuItem(
                    value: state,
                    child: Text(state),
                  )).toList(),
                  onChanged: (value) => setState(() => _selectedState = value!),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGreeting(String userName) {
    return Column(
      children: [
        Text('Hello, $userName!',
          style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
        const SizedBox(height: 6),
        Text(_isSpeaking ? '🔊 Speaking...' : '🌾 Ask me about mandi prices',
          style: GoogleFonts.poppins(fontSize: 15, color: Colors.white70)),
        Text('Powered by AgMarkNet',
          style: GoogleFonts.poppins(fontSize: 11, color: Colors.white54, fontStyle: FontStyle.italic)),
      ],
    );
  }

  Widget _buildMicButton() {
    return GestureDetector(
      onTap: _isListening ? _stopListening : _startListening,
      child: AnimatedBuilder(
        animation: _pulseAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _isListening ? _pulseAnimation.value : 1.0,
            child: Container(
              width: 120, height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _isListening ? Colors.red : Colors.white,
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.25), blurRadius: 25, offset: const Offset(0, 8)),
                  if (_isListening) BoxShadow(color: Colors.red.withOpacity(0.5), blurRadius: 40, spreadRadius: 10),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    _isListening ? Icons.stop : Icons.mic,
                    size: 45,
                    color: _isListening ? Colors.white : const Color(0xFF2E7D32),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _isListening ? 'TAP TO STOP' : 'TAP TO SPEAK',
                    style: GoogleFonts.poppins(
                      fontSize: 9, 
                      color: _isListening ? Colors.white : const Color(0xFF2E7D32),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSpokenText() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 25),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.person, color: Colors.white, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              '"$_spokenText"',
              style: GoogleFonts.poppins(color: Colors.white, fontSize: 13, fontStyle: FontStyle.italic),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResponseArea() {
    if (_responseText.isEmpty && !_isLoading) {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 25),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.12),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.2)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.tips_and_updates, color: Colors.white70, size: 36),
            const SizedBox(height: 12),
            Text('Tap the microphone and say:',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13)),
            const SizedBox(height: 10),
            Text('"What is the price of tomato?"',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            Text('or "Onion rate today"',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13)),
            const SizedBox(height: 12),
            Text('🌐 Live prices from AgMarkNet API',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(color: Colors.white54, fontSize: 11)),
          ],
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 20, offset: const Offset(0, 8))],
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(_isSpeaking ? Icons.volume_up : Icons.smart_toy, color: const Color(0xFF2E7D32), size: 22),
                const SizedBox(width: 10),
                Text(_isSpeaking ? 'Speaking...' : 'AgMarkNet Response', 
                  style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey[600], fontWeight: FontWeight.w500)),
                const Spacer(),
                if (_isSpeaking)
                  GestureDetector(
                    onTap: () => _tts.stop(),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.red.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text('Stop', style: GoogleFonts.poppins(color: Colors.red, fontSize: 11, fontWeight: FontWeight.w500)),
                    ),
                  ),
              ],
            ),
            const Divider(height: 20),
            if (_isLoading)
              const Center(
                child: Column(
                  children: [
                    CircularProgressIndicator(color: Color(0xFF2E7D32)),
                    SizedBox(height: 12),
                    Text('Fetching live prices from AgMarkNet...')
                  ],
                ),
              )
            else
              Text(_responseText,
                style: GoogleFonts.poppins(fontSize: 14, height: 1.6, color: const Color(0xFF1B5E20))),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        alignment: WrapAlignment.center,
        children: [
          _buildQuickAction('🍅 Tomato', () => _fetchAgMarkNetPrice('tomato', _selectedState)),
          _buildQuickAction('🧅 Onion', () => _fetchAgMarkNetPrice('onion', _selectedState)),
          _buildQuickAction('🥔 Potato', () => _fetchAgMarkNetPrice('potato', _selectedState)),
          _buildQuickAction('🌾 Wheat', () => _fetchAgMarkNetPrice('wheat', _selectedState)),
          _buildQuickAction('🍚 Rice', () => _fetchAgMarkNetPrice('rice', _selectedState)),
        ],
      ),
    );
  }

  Widget _buildQuickAction(String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.18),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(0.25)),
        ),
        child: Text(label, style: GoogleFonts.poppins(fontSize: 12, color: Colors.white, fontWeight: FontWeight.w500)),
      ),
    );
  }
}

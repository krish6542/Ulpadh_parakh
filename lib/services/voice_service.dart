/// Speech Recognition Service for Fasal-Parakh
/// 
/// Handles voice commands for hands-free operation.
/// 
/// TODO: Integrate with Bhashini API for:
/// - Hindi speech recognition
/// - Regional language support (Marathi, Telugu, Tamil, etc.)
/// - Voice responses in local languages
/// 
/// Example voice commands to support:
/// - "Scan tomato" → Opens camera and sets produce type
/// - "Check bazaar rate" → Shows market prices
/// - "Store or sell?" → Runs decision engine
/// - "Book storage" → Initiates storage booking

import 'package:speech_to_text/speech_to_text.dart' as stt;

class VoiceService {
  static final stt.SpeechToText _speech = stt.SpeechToText();
  static bool _isInitialized = false;

  /// Initialize the speech recognition service
  static Future<bool> initialize() async {
    if (_isInitialized) return true;

    try {
      _isInitialized = await _speech.initialize(
        onError: (error) => print('Speech error: $error'),
        onStatus: (status) => print('Speech status: $status'),
      );
      return _isInitialized;
    } catch (e) {
      print('Speech initialization error: $e');
      return false;
    }
  }

  /// Start listening for voice commands
  /// 
  /// TODO: Hook this into Bhashini API for Hindi/regional language support
  /// The flow would be:
  /// 1. Capture audio via speech_to_text
  /// 2. Send to Bhashini ASR for transcription
  /// 3. Parse command from transcription
  /// 4. Execute corresponding action
  static Future<String?> listen({
    Duration timeout = const Duration(seconds: 5),
    String locale = 'en_US', // Changed default to US English
  }) async {
    if (!_isInitialized) {
      final success = await initialize();
      if (!success) return null;
    }

    String? result;

    await _speech.listen(
      onResult: (speechResult) {
        if (speechResult.finalResult) {
          result = speechResult.recognizedWords;
        }
      },
      listenFor: timeout,
      localeId: locale,
      cancelOnError: true,
      partialResults: false,
    );

    // Wait for result
    await Future.delayed(timeout + const Duration(seconds: 1));

    return result;
  }

  /// Stop listening
  static Future<void> stop() async {
    await _speech.stop();
  }

  /// Parse voice command into action
  /// 
  /// Returns action type: 'scan', 'market', 'decide', 'store', 'sell', 'unknown'
  static String parseCommand(String command) {
    final lower = command.toLowerCase();

    if (lower.contains('scan') || lower.contains('camera') || lower.contains('photo')) {
      return 'scan';
    }
    if (lower.contains('market') || lower.contains('price') || lower.contains('bazaar') || lower.contains('rate')) {
      return 'market';
    }
    if (lower.contains('store') && lower.contains('sell')) {
      return 'decide';
    }
    if (lower.contains('store') || lower.contains('storage') || lower.contains('book')) {
      return 'store';
    }
    if (lower.contains('sell') || lower.contains('buyer') || lower.contains('find')) {
      return 'sell';
    }

    return 'unknown';
  }

  /// Check if speech recognition is available
  static bool get isAvailable => _isInitialized && _speech.isAvailable;

  /// Check if currently listening
  static bool get isListening => _speech.isListening;
}

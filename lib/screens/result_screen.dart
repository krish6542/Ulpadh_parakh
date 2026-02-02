import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/produce_item.dart';
import '../services/mock_data_service.dart';
import '../services/vision_service.dart';
import '../utils/decision_engine.dart';

/// Result Screen - The "Wow" factor screen
/// 
/// Displays:
/// - Produce quality analysis
/// - Market price insights
/// - Storage vs Sell recommendation
/// - Action buttons for next steps
class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> with SingleTickerProviderStateMixin {
  bool _isLoading = true;
  int _loadingStep = 0;
  ProduceItem? _produceItem;
  DecisionResult? _decision;
  VisionResult? _visionResult;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  final List<String> _loadingMessages = [
    'Loading AI Model...',
    'Analyzing Image...',
    'Checking Market Prices...',
    'Calculating Best Option...',
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );
    
    // Defer data loading to after build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });
  }

  Future<void> _loadData() async {
    // Get image bytes from navigation arguments
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final Uint8List? imageBytes = args?['imageBytes'];
    
    // Step 1: Load model
    setState(() => _loadingStep = 0);
    await VisionService.loadModel();
    await Future.delayed(const Duration(milliseconds: 400));
    
    // Step 2: Analyze image
    if (mounted) setState(() => _loadingStep = 1);
    
    VisionResult? visionResult;
    if (imageBytes != null) {
      visionResult = await VisionService.analyze(imageBytes);
    }
    await Future.delayed(const Duration(milliseconds: 400));
    
    // Step 3: Get market data
    if (mounted) setState(() => _loadingStep = 2);
    await Future.delayed(const Duration(milliseconds: 400));
    
    // Step 4: Calculate recommendation
    if (mounted) setState(() => _loadingStep = 3);
    
    // Create produce item from vision result or use mock data
    ProduceItem item;
    if (visionResult != null && visionResult.isValid) {
      item = ProduceItem(
        name: visionResult.produceClass,
        variety: visionResult.detailedClass ?? visionResult.produceClass,
        freshnessScore: visionResult.freshnessScore,
        estimatedShelfLife: _estimateShelfLife(visionResult.freshnessScore),
        currentPrice: await MockDataService.getMarketPrice(visionResult.produceClass),
        predictedPriceChange: await MockDataService.getPriceTrend(visionResult.produceClass),
        demandLevel: 'Medium',
        captureTime: DateTime.now(),
        ripenessLevel: visionResult.ripenessLevel, // Pass ripeness for tomato detection
      );
    } else {
      // Fallback to mock data
      item = await MockDataService.analyzeProduce();
    }
    
    final decision = DecisionEngine.getRecommendation(item);

    if (mounted) {
      setState(() {
        _produceItem = item;
        _decision = decision;
        _visionResult = visionResult;
        _isLoading = false;
      });
      _animationController.forward();
    }
  }
  
  int _estimateShelfLife(int freshnessScore) {
    if (freshnessScore >= 90) return 7;
    if (freshnessScore >= 80) return 5;
    if (freshnessScore >= 70) return 3;
    if (freshnessScore >= 50) return 2;
    return 1;
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return _buildLoadingScreen();
    }
    return _buildResultScreen();
  }

  Widget _buildLoadingScreen() {
    return Scaffold(
      backgroundColor: const Color(0xFF1a1a2e),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animated Scanner
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF43A047).withOpacity(0.3),
                      width: 3,
                    ),
                  ),
                ),
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF43A047).withOpacity(0.5),
                      width: 3,
                    ),
                  ),
                ),
                Container(
                  width: 90,
                  height: 90,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [Color(0xFF43A047), Color(0xFF2E7D32)],
                    ),
                  ),
                  child: const Icon(
                    Icons.eco,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 50),
            // Loading Message
            Text(
              _loadingMessages[_loadingStep],
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 20),
            // Progress Dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _loadingMessages.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: index == _loadingStep ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: index <= _loadingStep
                        ? const Color(0xFF43A047)
                        : Colors.white24,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultScreen() {
    final isStore = _decision!.isStore;
    final isProcess = _decision!.isProcess;
    
    // Color scheme: Green for STORE, Red for SELL, Orange for PROCESS
    Color primaryColor;
    Color lightColor;
    if (isStore) {
      primaryColor = const Color(0xFF2E7D32);
      lightColor = const Color(0xFF43A047);
    } else if (isProcess) {
      primaryColor = const Color(0xFFE65100);
      lightColor = const Color(0xFFFF9800);
    } else {
      primaryColor = const Color(0xFFD32F2F);
      lightColor = const Color(0xFFE57373);
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // Header with Verdict
          _buildHeader(isStore, isProcess, primaryColor, lightColor),
          
          // Content
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // Quality Card
                  _buildQualityCard(),
                  const SizedBox(height: 16),
                  // Tomato Ripeness Card (if tomato detected)
                  if (_visionResult?.hasTomatoAnalysis == true)
                    _buildTomatoRipenessCard(),
                  if (_visionResult?.hasTomatoAnalysis == true)
                    const SizedBox(height: 16),
                  // Market Card
                  _buildMarketCard(),
                  const SizedBox(height: 16),
                  // Decision Factors
                  _buildFactorsCard(),
                  const SizedBox(height: 16),
                  // Profit Calculation
                  _buildProfitCard(isStore),
                  const SizedBox(height: 100), // Space for bottom button
                ],
              ),
            ),
          ),
        ],
      ),
      // Action Button
      bottomSheet: _buildActionButton(isStore, primaryColor),
    );
  }

  Widget _buildHeader(bool isStore, bool isProcess, Color primaryColor, Color lightColor) {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 10,
        bottom: 30,
        left: 20,
        right: 20,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [primaryColor, lightColor],
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          // Top Bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () => Navigator.popUntil(context, (route) => route.isFirst),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close, color: Colors.white, size: 20),
                ),
              ),
              Text(
                'Analysis Complete',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.share, color: Colors.white, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 25),
          // Verdict Card
          ScaleTransition(
            scale: _scaleAnimation,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isStore ? Icons.inventory_2_rounded : (isProcess ? Icons.factory_rounded : Icons.sell_rounded),
                      size: 35,
                      color: primaryColor,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    isStore ? 'STORE' : (isProcess ? 'PROCESS' : 'SELL NOW'),
                    style: GoogleFonts.poppins(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _decision!.reasoning,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: Colors.grey[600],
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQualityCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: const Color(0xFF43A047).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.eco,
                  color: Color(0xFF43A047),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Produce Quality',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                    Text(
                      _produceItem!.name,
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: _getFreshnessColor().withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${_produceItem!.freshnessScore}% ${_produceItem!.freshnessLabel}',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: _getFreshnessColor(),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Freshness Bar
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Freshness Score',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: Colors.grey[600],
                    ),
                  ),
                  Text(
                    '${_produceItem!.freshnessScore}/100',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: _produceItem!.freshnessScore / 100,
                  minHeight: 10,
                  backgroundColor: Colors.grey[200],
                  valueColor: AlwaysStoppedAnimation(_getFreshnessColor()),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Shelf Life
          Row(
            children: [
              Icon(Icons.schedule, size: 18, color: Colors.grey[600]),
              const SizedBox(width: 8),
              Text(
                'Predicted Shelf Life: ',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: Colors.grey[600],
                ),
              ),
              Text(
                '${_produceItem!.predictedShelfLife} days',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Build tomato ripeness card with color analysis
  Widget _buildTomatoRipenessCard() {
    final tomato = _visionResult!.tomatoAnalysis!;
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  '🍅',
                  style: TextStyle(fontSize: 28),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Tomato Ripeness',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                    Text(
                      tomato.ripenessName,
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              // Ripeness emoji indicator
              Text(
                tomato.ripenessEmoji,
                style: const TextStyle(fontSize: 32),
              ),
            ],
          ),
          const SizedBox(height: 20),
          
          // Color Distribution Bar
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Color Analysis',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 8),
              // Color bar
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Row(
                  children: [
                    // Red portion
                    Expanded(
                      flex: tomato.redPercentage.round().clamp(1, 100),
                      child: Container(
                        height: 20,
                        color: Colors.red,
                        alignment: Alignment.center,
                        child: tomato.redPercentage > 15 
                          ? Text('${tomato.redPercentage.round()}%', 
                              style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))
                          : null,
                      ),
                    ),
                    // Yellow/Orange portion
                    Expanded(
                      flex: tomato.yellowPercentage.round().clamp(1, 100),
                      child: Container(
                        height: 20,
                        color: Colors.orange,
                        alignment: Alignment.center,
                        child: tomato.yellowPercentage > 15 
                          ? Text('${tomato.yellowPercentage.round()}%', 
                              style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))
                          : null,
                      ),
                    ),
                    // Green portion
                    Expanded(
                      flex: tomato.greenPercentage.round().clamp(1, 100),
                      child: Container(
                        height: 20,
                        color: Colors.green,
                        alignment: Alignment.center,
                        child: tomato.greenPercentage > 15 
                          ? Text('${tomato.greenPercentage.round()}%', 
                              style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))
                          : null,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              // Legend
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildColorLegend('Red', Colors.red, tomato.redPercentage),
                  _buildColorLegend('Yellow', Colors.orange, tomato.yellowPercentage),
                  _buildColorLegend('Green', Colors.green, tomato.greenPercentage),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Days to Ripe
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: tomato.estimatedDaysToRipe == 0 
                  ? Colors.green.withOpacity(0.1)
                  : Colors.orange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(
                  tomato.estimatedDaysToRipe == 0 
                      ? Icons.check_circle 
                      : Icons.schedule,
                  color: tomato.estimatedDaysToRipe == 0 
                      ? Colors.green 
                      : Colors.orange,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tomato.estimatedDaysToRipe == 0 
                            ? 'Ready to Sell!' 
                            : '${tomato.estimatedDaysToRipe} days to full ripeness',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        tomato.recommendation,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildColorLegend(String label, Color color, double percentage) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          '$label: ${percentage.toStringAsFixed(1)}%',
          style: GoogleFonts.poppins(
            fontSize: 11,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildMarketCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.trending_up,
                  color: Colors.orange,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Market Insights',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildPriceItem(
                  'Current Price',
                  '₹${_produceItem!.currentMarketPrice.toStringAsFixed(0)}/kg',
                  Icons.today,
                  Colors.blue,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildPriceItem(
                  'Future Price',
                  '₹${_produceItem!.futureMarketPrice.toStringAsFixed(0)}/kg',
                  Icons.event,
                  Colors.purple,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(
                  _produceItem!.futureMarketPrice > _produceItem!.currentMarketPrice
                      ? Icons.arrow_upward
                      : Icons.arrow_downward,
                  color: _produceItem!.futureMarketPrice > _produceItem!.currentMarketPrice
                      ? Colors.green
                      : Colors.red,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  'Price Trend: ${_produceItem!.priceTrend}',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                Text(
                  'Storage: ₹${_produceItem!.storageCost}/kg/day',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceItem(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 6),
              Text(
                label,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFactorsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.indigo.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.analytics,
                  color: Colors.indigo,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Decision Factors',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...(_decision!.factors.map((factor) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Text(
              factor,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: Colors.grey[700],
                height: 1.4,
              ),
            ),
          ))),
        ],
      ),
    );
  }

  Widget _buildProfitCard(bool isStore) {
    final immediateValue = DecisionEngine.getImmediateSellValue(_produceItem!);
    final futureValue = DecisionEngine.getFutureSellValue(_produceItem!);
    final difference = futureValue - immediateValue;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isStore
              ? [const Color(0xFF2E7D32), const Color(0xFF43A047)]
              : [const Color(0xFFD32F2F), const Color(0xFFE57373)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            isStore ? 'Potential Profit by Storing' : 'Sell Now Value',
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            isStore 
                ? '+₹${difference.toStringAsFixed(0)}'
                : '₹${immediateValue.toStringAsFixed(0)}',
            style: GoogleFonts.poppins(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            isStore
                ? 'for 100kg over ${_produceItem!.predictedShelfLife} days'
                : 'for 100kg at current market rate',
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: Colors.white60,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(bool isStore, Color primaryColor) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: GestureDetector(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  isStore 
                      ? '📦 Connecting to nearby cold storage...'
                      : '🛒 Finding buyers in your area...',
                  style: GoogleFonts.poppins(),
                ),
                backgroundColor: primaryColor,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
          },
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [primaryColor, primaryColor.withOpacity(0.8)],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: primaryColor.withOpacity(0.4),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isStore ? Icons.inventory_2_rounded : Icons.store_rounded,
                  color: Colors.white,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Text(
                  isStore ? 'Book Storage' : 'Find Buyer',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getFreshnessColor() {
    final score = _produceItem!.freshnessScore;
    if (score >= 75) return const Color(0xFF43A047);
    if (score >= 50) return Colors.orange;
    return Colors.red;
  }
}

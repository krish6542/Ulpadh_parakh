import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../logic/state_provider.dart';
import '../models/produce_item.dart';
import '../utils/decision_engine.dart';

/// Decision Card Screen - The "Wow" factor verdict screen
/// 
/// Green Card = STORE (wait for better prices)
/// Red Card = SELL NOW (sell immediately)
class DecisionCardScreen extends StatefulWidget {
  const DecisionCardScreen({super.key});

  @override
  State<DecisionCardScreen> createState() => _DecisionCardScreenState();
}

class _DecisionCardScreenState extends State<DecisionCardScreen> 
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final item = appState.currentScan;
    final decision = appState.currentDecision;

    if (item == null || decision == null) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 60, color: Colors.grey),
              const SizedBox(height: 16),
              Text('No scan data available', 
                  style: GoogleFonts.poppins(fontSize: 18)),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Go Back'),
              ),
            ],
          ),
        ),
      );
    }

    final isStore = decision.isStore;
    final isProcess = decision.isProcess;
    
    // Color scheme: Green for STORE, Red for SELL, Orange for PROCESS
    Color primaryColor;
    Color lightColor;
    if (isStore) {
      primaryColor = const Color(0xFF2E7D32);
      lightColor = const Color(0xFF43A047);
    } else if (isProcess) {
      primaryColor = const Color(0xFFE65100); // Deep Orange
      lightColor = const Color(0xFFFF9800);   // Orange
    } else {
      primaryColor = const Color(0xFFD32F2F);
      lightColor = const Color(0xFFE57373);
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // Hero Card
          _buildHeroCard(isStore, isProcess, primaryColor, lightColor, item, decision),
          
          // Details Section
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildAnalysisCard(item),
                  const SizedBox(height: 16),
                  _buildMarketCard(item),
                  const SizedBox(height: 16),
                  _buildProfitCard(isStore, decision, item),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: item != null 
          ? _buildActionButton(isStore, primaryColor, appState, item)
          : null,
    );
  }

  Widget _buildHeroCard(bool isStore, bool isProcess, Color primaryColor, Color lightColor, 
      ProduceItem item, DecisionResult decision) {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 20,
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
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.4),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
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
                  width: 45,
                  height: 45,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.home, color: Colors.white, size: 22),
                ),
              ),
              Text(
                '${item.name} Analysis',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              GestureDetector(
                onTap: () {
                  // TODO: Share functionality
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Sharing coming soon!')),
                  );
                },
                child: Container(
                  width: 45,
                  height: 45,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.share, color: Colors.white, size: 22),
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          
          // Main Verdict Card
          ScaleTransition(
            scale: _scaleAnimation,
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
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
                    // Icon
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: primaryColor.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isStore ? Icons.inventory_2 : (isProcess ? Icons.factory : Icons.storefront),
                        size: 40,
                        color: primaryColor,
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // Verdict Text
                    Text(
                      isStore ? 'STORE' : (isProcess ? 'PROCESS' : 'SELL NOW'),
                      style: GoogleFonts.poppins(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                        letterSpacing: 3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    
                    // Reasoning
                    Text(
                      decision.reasoning,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey[600],
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalysisCard(ProduceItem item) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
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
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF43A047).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.analytics, color: Color(0xFF43A047)),
              ),
              const SizedBox(width: 12),
              Text(
                'Quality Analysis',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildMetricRow('Freshness Score', '${item.freshnessScore}%', 
              item.freshnessScore > 70 ? Colors.green : Colors.orange),
          const SizedBox(height: 12),
          _buildMetricRow('Quality Grade', item.freshnessLabel, 
              Colors.blue),
          const SizedBox(height: 12),
          _buildMetricRow('Shelf Life', '${item.predictedShelfLife} days', 
              Colors.purple),
        ],
      ),
    );
  }

  Widget _buildMarketCard(ProduceItem item) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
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
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.trending_up, color: Colors.orange),
              ),
              const SizedBox(width: 12),
              Text(
                'Market Prices',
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
                child: _buildPriceBox(
                  'Current',
                  '₹${item.currentMarketPrice.toStringAsFixed(0)}',
                  '/kg',
                  Colors.blue,
                ),
              ),
              const SizedBox(width: 12),
              const Icon(Icons.arrow_forward, color: Colors.grey),
              const SizedBox(width: 12),
              Expanded(
                child: _buildPriceBox(
                  'In ${item.predictedShelfLife} days',
                  '₹${item.futureMarketPrice.toStringAsFixed(0)}',
                  '/kg',
                  Colors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline, size: 18, color: Colors.grey),
                const SizedBox(width: 8),
                Text(
                  'Storage cost: ₹${item.storageCost}/kg/day',
                  style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey[700]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceBox(String label, String value, String unit, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
          ),
          const SizedBox(height: 4),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: value,
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                TextSpan(
                  text: unit,
                  style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfitCard(bool isStore, DecisionResult decision, ProduceItem item) {
    final immediateValue = DecisionEngine.getImmediateSellValue(item);
    final futureValue = DecisionEngine.getFutureSellValue(item);
    final difference = futureValue - immediateValue;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isStore
              ? [const Color(0xFF2E7D32), const Color(0xFF43A047)]
              : [const Color(0xFFD32F2F), const Color(0xFFE57373)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: (isStore ? Colors.green : Colors.red).withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            isStore ? '💰 Potential Extra Profit' : '💵 Sell Now Value',
            style: GoogleFonts.poppins(fontSize: 14, color: Colors.white70),
          ),
          const SizedBox(height: 8),
          Text(
            isStore ? '+₹${difference.toStringAsFixed(0)}' : '₹${immediateValue.toStringAsFixed(0)}',
            style: GoogleFonts.poppins(
              fontSize: 42,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            isStore 
                ? 'by storing for ${item.predictedShelfLife} days (100kg)'
                : 'for 100kg at today\'s rate',
            style: GoogleFonts.poppins(fontSize: 12, color: Colors.white60),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricRow(String label, String value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[600]),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(bool isStore, Color color, AppState appState, ProduceItem item) {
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
          onTap: () async {
            // Save scan to database
            await appState.saveCurrentScan();
            
            _showDealerSelectionSheet(context, appState, isStore, color, item.freshnessScore);
          },
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color, color.withOpacity(0.8)],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.4),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isStore ? Icons.inventory_2 : Icons.store,
                  color: Colors.white,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Text(
                  isStore ? 'Book Cold Storage' : 'Find Buyer Now',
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

  void _showDealerSelectionSheet(BuildContext context, AppState appState, bool isStore, Color color, int freshnessScore) async {
    final userDistrict = appState.userDistrict;
    final db = appState.database;
    
    // Determine category based on freshness
    String targetCategory;
    String categoryLabel;
    
    if (freshnessScore >= 90) {
      targetCategory = 'A';
      categoryLabel = 'Premium (Grade A)';
    } else if (freshnessScore >= 70) {
      targetCategory = 'B';
      categoryLabel = 'Standard (Grade B)';
    } else if (freshnessScore >= 60) {
      targetCategory = 'C';
      categoryLabel = 'Local (Grade C)';
    } else {
      targetCategory = 'D';
      categoryLabel = 'Processing (Grade D)';
    }
    
    // First try to get dealers from same district AND matching category
    List dealers = await db.getDealersByDistrictAndCategory(userDistrict, targetCategory);
    bool exactMatch = dealers.isNotEmpty;
    bool locationFallback = false;
    
    // If no matching dealers in district, try ANY category in SAME district
    if (dealers.isEmpty) {
      dealers = await db.getDealersByDistrict(userDistrict);
      if (dealers.isNotEmpty) {
        locationFallback = true;
      }
    }
    
    // STRICT RULE: Do NOT show dealers from other districts
    
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          height: MediaQuery.of(context).size.height * 0.7,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(isStore ? Icons.warehouse : Icons.store, color: color),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      isStore ? 'Select Warehouse' : 'Find Buyers Near You', 
                      style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold)
                    ),
                  ),
                ],
              ),
              if (exactMatch)
                Container(
                  margin: const EdgeInsets.only(top: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.check_circle, size: 16, color: Colors.green[700]),
                      const SizedBox(width: 4),
                      Text('Found Category $targetCategory dealers in $userDistrict', style: TextStyle(color: Colors.green[700], fontSize: 12)),
                    ],
                  ),
                )
              else if (locationFallback)
                 Container(
                  margin: const EdgeInsets.only(top: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.orange[50],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.orange[700], size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'No Category $targetCategory dealers found in $userDistrict. Showing other dealers in your city.',
                          style: TextStyle(color: Colors.orange[800], fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 16),
              Expanded(
                child: dealers.isEmpty 
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.location_off, size: 48, color: Colors.grey[400]),
                          const SizedBox(height: 12),
                          Text(
                            "No dealers found in $userDistrict", 
                            style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey[600]),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Try changing your location in profile", 
                            style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[500]),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: dealers.length,
                      itemBuilder: (context, index) {
                        final dealer = dealers[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          elevation: 2,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          child: ListTile(
                            leading: Stack(
                              children: [
                                CircleAvatar(
                                  backgroundColor: color.withOpacity(0.1),
                                  child: Icon(Icons.store, color: color),
                                ),
                                Positioned(
                                  right: 0,
                                  bottom: 0,
                                  child: Container(
                                    padding: EdgeInsets.all(2),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Container(
                                      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                                      decoration: BoxDecoration(
                                        color: Colors.blue[800],
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        dealer.category,
                                        style: TextStyle(fontSize: 8, color: Colors.white, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            title: Text(dealer.name, style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                            subtitle: Row(
                              children: [
                                Icon(Icons.location_on, size: 14, color: Colors.grey),
                                const SizedBox(width: 4),
                                Text(dealer.district),
                              ],
                            ),
                            trailing: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: color,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                                _showConfirmationDialog(context, appState, dealer, isStore);
                              },
                              child: const Text('Select'),
                            ),
                          ),
                        );
                      },
                    ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showConfirmationDialog(BuildContext context, AppState appState, dynamic dealer, bool isStore) {
    final qtyController = TextEditingController(text: "100.0");
    final priceController = TextEditingController(text: appState.currentScan?.currentMarketPrice.toString() ?? "10.0");
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isStore ? 'Request Storage' : 'Request Sale'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
             TextField(
               controller: qtyController,
               keyboardType: TextInputType.number,
               decoration: const InputDecoration(labelText: 'Quantity (Kg)', border: OutlineInputBorder()),
             ),
             const SizedBox(height: 12),
             TextField(
               controller: priceController,
               keyboardType: TextInputType.number,
               decoration: const InputDecoration(labelText: 'Proposed Price / Kg', border: OutlineInputBorder()),
             ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              await appState.createRequest(
                dealer.id,
                appState.currentScan!.name,
                double.tryParse(qtyController.text) ?? 0.0,
                double.tryParse(priceController.text) ?? 0.0,
              );
              Navigator.pop(context); // Close dialog
              Navigator.pop(context); // Close decision screen
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Request Sent to Dealer!")));
            },
            child: const Text('Send Request'),
          ),
        ],
      ),
    );
  }
}

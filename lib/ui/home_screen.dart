import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../logic/state_provider.dart';
import '../logic/database.dart';
import 'package:drift/drift.dart' as drift;

/// Home Screen - Main landing page for Farmers
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AppState>().loadScanHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    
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
              _buildHeader(appState),
              const SizedBox(height: 30),
              _buildMainActions(context),
              const SizedBox(height: 20),
              _buildDealerButton(context, appState),
              const SizedBox(height: 20),
              _buildRecentScans(appState),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(AppState appState) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            width: 55, height: 55,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.agriculture, color: Colors.white, size: 30),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('नमस्ते! 🙏', style: GoogleFonts.poppins(fontSize: 14, color: Colors.white70)),
                Text(appState.userName, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
                Text(appState.userDistrict, style: GoogleFonts.poppins(fontSize: 12, color: Colors.white70)),
              ],
            ),
          ),
          // Logout Button
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white70),
            tooltip: 'Logout',
            onPressed: () async {
              await appState.logout();
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMainActions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => Navigator.pushNamed(context, '/camera'),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 28),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 30, offset: const Offset(0, 15))],
              ),
              child: Column(
                children: [
                  Container(
                    width: 80, height: 80,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(colors: [Color(0xFF43A047), Color(0xFF2E7D32)]),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.camera_alt_rounded, size: 40, color: Colors.white),
                  ),
                  const SizedBox(height: 16),
                  Text('Scan Produce', style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w600, color: const Color(0xFF2E7D32))),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () => Navigator.pushNamed(context, '/voice'),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withOpacity(0.3)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.mic, color: Colors.white, size: 26),
                  const SizedBox(width: 12),
                  Text('Voice Assistant', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDealerButton(BuildContext context, AppState appState) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => _showNearbyDealers(context, appState),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: Colors.blue[700],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.store, color: Colors.white, size: 24),
                  const SizedBox(width: 12),
                  Text('Find Nearby Dealers', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(appState.userDistrict, style: const TextStyle(color: Colors.white, fontSize: 11)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Register Complaint Button
          GestureDetector(
            onTap: () => _showComplaintDialog(context, appState),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: Colors.orange[700],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.report_problem, color: Colors.white, size: 22),
                  const SizedBox(width: 10),
                  Text('Register Complaint', style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showComplaintDialog(BuildContext context, AppState appState) {
    String selectedCategory = 'dealer';
    final descController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Row(
            children: [
              Icon(Icons.report_problem, color: Colors.orange[700]),
              const SizedBox(width: 8),
              const Text('Register Complaint'),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Category:'),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: selectedCategory,
                  decoration: const InputDecoration(border: OutlineInputBorder()),
                  items: const [
                    DropdownMenuItem(value: 'dealer', child: Text('Dealer Issue')),
                    DropdownMenuItem(value: 'price', child: Text('Price Dispute')),
                    DropdownMenuItem(value: 'quality', child: Text('Quality Issue')),
                    DropdownMenuItem(value: 'other', child: Text('Other')),
                  ],
                  onChanged: (v) => setState(() => selectedCategory = v!),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: descController,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Describe your complaint',
                    hintText: 'Please provide details...',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () async {
                if (descController.text.isNotEmpty) {
                  final db = appState.database;
                  final user = appState.currentUser;
                  if (user != null) {
                    await db.createComplaint(ComplaintsCompanion(
                      userId: drift.Value(user.id),
                      category: drift.Value(selectedCategory),
                      description: drift.Value(descController.text),
                      createdAt: drift.Value(DateTime.now()),
                    ));
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Complaint registered! Admin will review it.'), backgroundColor: Colors.orange),
                    );
                  }
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange[700]),
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }

  void _showNearbyDealers(BuildContext context, AppState appState) {
    final db = appState.database;
    final userDistrict = appState.userDistrict;
    
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.store, color: Colors.blue[700]),
                  const SizedBox(width: 12),
                  Text('Dealers near $userDistrict', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: FutureBuilder<List<User>>(
                future: db.getDealersByDistrict(userDistrict),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
                  final dealers = snapshot.data!;
                  
                  if (dealers.isEmpty) {
                    // Show all dealers if none in district
                    return FutureBuilder<List<User>>(
                      future: db.getAllDealers(),
                      builder: (context, allSnapshot) {
                        if (!allSnapshot.hasData) return const Center(child: CircularProgressIndicator());
                        final allDealers = allSnapshot.data!;
                        
                        if (allDealers.isEmpty) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.store_mall_directory, size: 64, color: Colors.grey[300]),
                                const SizedBox(height: 16),
                                Text('No dealers registered yet', style: TextStyle(color: Colors.grey[600])),
                              ],
                            ),
                          );
                        }
                        
                        return Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              color: Colors.orange[50],
                              child: Row(
                                children: [
                                  Icon(Icons.info_outline, color: Colors.orange[700], size: 18),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'No dealers in $userDistrict. Showing all dealers.',
                                      style: TextStyle(color: Colors.orange[800], fontSize: 12),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(child: _buildDealerList(allDealers, appState)),
                          ],
                        );
                      },
                    );
                  }
                  
                  return _buildDealerList(dealers, appState);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDealerList(List<User> dealers, AppState appState) {
    return ListView.builder(
      itemCount: dealers.length,
      itemBuilder: (context, index) {
        final dealer = dealers[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.blue[100],
            child: Text(dealer.name.isNotEmpty ? dealer.name[0].toUpperCase() : '?',
                       style: TextStyle(color: Colors.blue[700], fontWeight: FontWeight.bold)),
          ),
          title: Text(dealer.name, style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text('📍 ${dealer.district} • ${dealer.phone}'),
          trailing: ElevatedButton(
            onPressed: () => _showSendRequestDialog(context, dealer, appState),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
            ),
            child: const Text('Send Request'),
          ),
        );
      },
    );
  }

  void _showSendRequestDialog(BuildContext context, User dealer, AppState appState) {
    final cropController = TextEditingController();
    final qtyController = TextEditingController();
    final priceController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Request to ${dealer.name}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: cropController,
              decoration: const InputDecoration(labelText: 'Crop Name', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: qtyController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Quantity (Kg)', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Price per Kg (₹)', border: OutlineInputBorder()),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              if (cropController.text.isNotEmpty && qtyController.text.isNotEmpty) {
                await appState.createRequest(
                  dealer.id,
                  cropController.text,
                  double.tryParse(qtyController.text) ?? 0,
                  double.tryParse(priceController.text) ?? 0,
                );
                Navigator.pop(context);
                Navigator.pop(context); // Close bottom sheet too
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Request sent to dealer!'), backgroundColor: Colors.green),
                );
              }
            },
            child: const Text('Send Request'),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentScans(AppState appState) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.only(top: 24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(topLeft: Radius.circular(32), topRight: Radius.circular(32)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text('Recent Scans', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: appState.scanHistory.isEmpty
                  ? Center(child: Text('No scans yet', style: GoogleFonts.poppins(color: Colors.grey)))
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: appState.scanHistory.length,
                      itemBuilder: (context, index) {
                        final scan = appState.scanHistory[index];
                        return ListTile(
                          leading: Icon(scan.recommendation == 'STORE' ? Icons.inventory_2 : Icons.sell,
                              color: scan.recommendation == 'STORE' ? Colors.green : Colors.red),
                          title: Text(scan.cropName),
                          subtitle: Text('${scan.freshnessScore}% Fresh'),
                          trailing: Text(scan.recommendation),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

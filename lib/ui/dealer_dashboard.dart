import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../logic/state_provider.dart';
import '../logic/database.dart';
import 'package:intl/intl.dart';
import 'package:drift/drift.dart' as drift;

class DealerDashboard extends StatefulWidget {
  const DealerDashboard({super.key});

  @override
  State<DealerDashboard> createState() => _DealerDashboardState();
}

class _DealerDashboardState extends State<DealerDashboard> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _refreshKey = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    context.read<AppState>().fetchDealerData();
  }

  void _refresh() {
    context.read<AppState>().fetchDealerData();
    setState(() => _refreshKey++);
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('Dealer Dashboard', style: GoogleFonts.poppins(color: Colors.white, fontSize: 18)),
                const SizedBox(width: 8),
                _buildCategoryBadge(appState.currentUser?.category ?? 'B'),
              ],
            ),
            Text(appState.userName, style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12)),
          ],
        ),
        backgroundColor: Colors.blue[800],
        actions: [
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.white),
            tooltip: 'Edit Category',
            onPressed: () => _showCategorySelectionDialog(appState),
          ),
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _refresh,
          ),
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            tooltip: 'Logout',
            onPressed: () async {
              await appState.logout();
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(icon: Icon(Icons.inventory_2), text: 'Inventory'),
            Tab(icon: Icon(Icons.assignment_ind), text: 'Farmer Requests'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildInventoryTab(),
          _buildRequestsTab(),
        ],
      ),
      floatingActionButton: _tabController.index == 0
          ? FloatingActionButton.extended(
              onPressed: _showAddInventoryDialog,
              backgroundColor: Colors.blue[800],
              icon: const Icon(Icons.add, color: Colors.white),
              label: const Text('Add Inventory', style: TextStyle(color: Colors.white)),
            )
          : null,
    );
  }

  Widget _buildInventoryTab() {
    final appState = context.watch<AppState>();
    final inventory = appState.dealerInventory;

    if (inventory.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inventory_2, size: 80, color: Colors.grey[300]),
            const SizedBox(height: 16),
            Text("Your inventory is empty", style: GoogleFonts.poppins(fontSize: 18, color: Colors.grey)),
            const SizedBox(height: 8),
            Text("Add inventory or accept farmer requests", style: GoogleFonts.poppins(color: Colors.grey[500])),
          ],
        ),
      );
    }

    return ListView.builder(
      key: ValueKey(_refreshKey),
      padding: const EdgeInsets.all(16),
      itemCount: inventory.length,
      itemBuilder: (context, index) {
        final item = inventory[index];
        final usagePercent = (item.quantityKg / item.capacityKg).clamp(0.0, 1.0);
        final isNearFull = usagePercent > 0.8;
        
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.blue[100],
                      radius: 24,
                      child: Text(item.cropName.isNotEmpty ? item.cropName[0].toUpperCase() : '?',
                                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue[800])),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.cropName, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
                          Row(
                            children: [
                              Icon(Icons.location_on, size: 14, color: Colors.grey[600]),
                              const SizedBox(width: 4),
                              Text(item.location, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () => _showEditInventoryDialog(item),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Storage Used', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                    Text(
                      '${item.quantityKg.toStringAsFixed(0)} / ${item.capacityKg.toStringAsFixed(0)} Kg',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: usagePercent,
                    minHeight: 12,
                    backgroundColor: Colors.grey[200],
                    valueColor: AlwaysStoppedAnimation(isNearFull ? Colors.orange : Colors.blue[600]),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Last Updated: ${DateFormat('MMM dd, HH:mm').format(item.lastUpdated)}',
                  style: TextStyle(color: Colors.grey[500], fontSize: 11),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showAddInventoryDialog() {
    final cropController = TextEditingController();
    final capacityController = TextEditingController(text: '1000');
    final locationController = TextEditingController(text: 'Warehouse');
    final cityController = TextEditingController(text: context.read<AppState>().userDistrict);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Inventory'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: cropController,
                decoration: const InputDecoration(labelText: 'Crop Name', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: capacityController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Capacity (Kg)', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: locationController,
                decoration: const InputDecoration(labelText: 'Storage Location Name', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: cityController,
                decoration: const InputDecoration(labelText: 'City / District', border: OutlineInputBorder(), hintText: 'e.g. Mumbai'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              final db = context.read<AppState>().database;
              final user = context.read<AppState>().currentUser;
              if (user != null && cropController.text.isNotEmpty) {
                // Location stores both location name and city
                final fullLocation = '${locationController.text}, ${cityController.text}';
                await db.addToInventory(DealerInventoryCompanion(
                  dealerId: drift.Value(user.id),
                  cropName: drift.Value(cropController.text),
                  quantityKg: const drift.Value(0),
                  capacityKg: drift.Value(double.tryParse(capacityController.text) ?? 1000),
                  location: drift.Value(fullLocation),
                  lastUpdated: drift.Value(DateTime.now()),
                ));
                Navigator.pop(context);
                _refresh();
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showEditInventoryDialog(DealerItem item) {
    final capacityController = TextEditingController(text: item.capacityKg.toStringAsFixed(0));
    final locationController = TextEditingController(text: item.location);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Edit ${item.cropName}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: capacityController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Max Capacity (Kg)', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: locationController,
              decoration: const InputDecoration(labelText: 'Location (Name, City)', border: OutlineInputBorder()),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              final db = context.read<AppState>().database;
              await db.updateInventorySettings(
                item.id,
                double.tryParse(capacityController.text) ?? item.capacityKg,
                locationController.text,
              );
              Navigator.pop(context);
              _refresh();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Widget _buildRequestsTab() {
    final appState = context.watch<AppState>();
    final requests = appState.dealerRequests;

    if (requests.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inbox, size: 80, color: Colors.grey[300]),
            const SizedBox(height: 16),
            Text('No farmer requests', style: GoogleFonts.poppins(fontSize: 18, color: Colors.grey)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: requests.length,
      itemBuilder: (context, index) {
        final req = requests[index];
        bool isPending = req.status == 'pending';
        bool isApproved = req.status == 'approved';
        bool isCancelled = req.status == 'cancelled';
        bool isFraudulent = req.status == 'fraudulent';
        
        Color statusColor = Colors.orange;
        if (isApproved) statusColor = Colors.green;
        if (isCancelled) statusColor = Colors.grey;
        if (isFraudulent) statusColor = Colors.red;
        
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.green[100],
                          child: const Icon(Icons.agriculture, color: Colors.green),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(req.cropName, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
                            FutureBuilder<User?>(
                              future: context.read<AppState>().database.getUserById(req.farmerId),
                              builder: (context, snapshot) {
                                final farmerName = snapshot.data?.name ?? 'Farmer #${req.farmerId}';
                                return Text('From: $farmerName', style: TextStyle(color: Colors.grey[600], fontSize: 12));
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        req.status.toUpperCase(),
                        style: GoogleFonts.poppins(fontSize: 11, color: statusColor, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const Divider(height: 24),
                
                // Info chips
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildInfoChip(Icons.scale, '${req.quantityKg} Kg'),
                    _buildInfoChip(Icons.currency_rupee, '₹${req.pricePerKg}/Kg'),
                    _buildInfoChip(Icons.calendar_today, DateFormat('MMM dd').format(req.requestDate)),
                  ],
                ),
                
                // Pending: Approve/Reject
                if (isPending) ...[
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            context.read<AppState>().database.updateTransactionStatus(req.id, 'rejected');
                            _refresh();
                          },
                          style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
                          child: const Text('Reject'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.blue[800], foregroundColor: Colors.white),
                          onPressed: () async {
                            await context.read<AppState>().approveRequest(req.id);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Request Approved! Added to inventory.'), backgroundColor: Colors.green),
                            );
                            _refresh();
                          },
                          icon: const Icon(Icons.check),
                          label: const Text('Approve'),
                        ),
                      ),
                    ],
                  ),
                ],
                
                // Approved: Cancel/Fraudulent buttons
                if (isApproved) ...[
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _showCancelDialog(req),
                          style: OutlinedButton.styleFrom(foregroundColor: Colors.grey[700]),
                          icon: const Icon(Icons.undo, size: 18),
                          label: const Text('Cancel'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _showFraudDialog(req),
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
                          icon: const Icon(Icons.warning, size: 18),
                          label: const Text('Fraudulent'),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  void _showCancelDialog(Transaction req) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel Transaction'),
        content: Text('This will remove ${req.quantityKg} Kg of ${req.cropName} from your inventory. Are you sure?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('No')),
          ElevatedButton(
            onPressed: () async {
              final db = context.read<AppState>().database;
              final user = context.read<AppState>().currentUser;
              if (user != null) {
                await db.cancelTransactionAndSubtract(req.id, user.id, req.cropName, req.quantityKg);
                Navigator.pop(context);
                _refresh();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Transaction cancelled. Inventory updated.'), backgroundColor: Colors.grey),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
            child: const Text('Yes, Cancel'),
          ),
        ],
      ),
    );
  }

  void _showFraudDialog(Transaction req) {
    final reasonController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.warning, color: Colors.red),
            const SizedBox(width: 8),
            const Text('Report Fraud'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('This will report the farmer to admin for fraudulent behavior and remove the goods from inventory.'),
            const SizedBox(height: 16),
            TextField(
              controller: reasonController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Reason for Report',
                hintText: 'e.g. Poor quality goods, misrepresented quantity...',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              final db = context.read<AppState>().database;
              final user = context.read<AppState>().currentUser;
              if (user != null && reasonController.text.isNotEmpty) {
                // Create fraud report
                await db.createFraudReport(FraudReportsCompanion(
                  farmerId: drift.Value(req.farmerId),
                  dealerId: drift.Value(user.id),
                  transactionId: drift.Value(req.id),
                  reason: drift.Value(reasonController.text),
                  reportedAt: drift.Value(DateTime.now()),
                ));
                
                // Cancel transaction and remove from inventory
                await db.cancelTransactionAndSubtract(req.id, user.id, req.cropName, req.quantityKg);
                
                // Mark as fraudulent
                await db.updateTransactionStatus(req.id, 'fraudulent');
                
                Navigator.pop(context);
                _refresh();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Fraud report sent to admin!'), backgroundColor: Colors.red),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Report Fraud'),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryBadge(String category) {
    Color color;
    String label;
    
    switch (category) {
      case 'A':
        color = Colors.green;
        label = 'A - Premium';
        break;
      case 'B':
        color = Colors.blue;
        label = 'B - Standard';
        break;
      case 'C':
        color = Colors.orange;
        label = 'C - Local';
        break;
      case 'D':
        color = Colors.red;
        label = 'D - Process';
        break;
      default:
        color = Colors.grey;
        label = category;
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color, width: 1.5),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 10),
      ),
    );
  }

  void _showCategorySelectionDialog(AppState appState) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Dealer Category'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCategoryOption(appState, 'A', 'Premium Storage (Freshness 90%+)'),
            _buildCategoryOption(appState, 'B', 'Wholesale Buyer (Freshness 70-89%)'),
            _buildCategoryOption(appState, 'C', 'Local Vendor (Freshness 60-69%)'),
            _buildCategoryOption(appState, 'D', 'Processing Unit (Freshness <60%)'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryOption(AppState appState, String category, String description) {
    final currentCategory = appState.currentUser?.category ?? 'B';
    final isSelected = currentCategory == category;
    
    return InkWell(
      onTap: () async {
        final user = appState.currentUser;
        if (user != null) {
          await appState.database.updateDealerCategory(user.id, category);
          // Refresh user data (simplified for now, ideally update state)
           Navigator.pop(context);
           _refresh();
           ScaffoldMessenger.of(context).showSnackBar(
             SnackBar(content: Text('Category updated to $category')),
           );
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        color: isSelected ? Colors.blue.withOpacity(0.1) : null,
        child: Row(
          children: [
            Radio<String>(
              value: category,
              groupValue: currentCategory,
              onChanged: null, // Handled by InkWell
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Category $category',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    description,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey[600]),
        const SizedBox(width: 4),
        Text(text, style: TextStyle(color: Colors.grey[700], fontWeight: FontWeight.w500)),
      ],
    );
  }
}

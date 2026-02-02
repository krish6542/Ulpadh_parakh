import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../logic/state_provider.dart';
import '../logic/database.dart';
import 'package:drift/drift.dart' as drift;

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  // Form Controllers
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _districtController = TextEditingController();
  String _selectedRole = 'farmer';
  
  // Refresh key for FutureBuilder
  int _refreshKey = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Admin Dashboard', style: GoogleFonts.poppins(color: Colors.white)),
        backgroundColor: Colors.black87,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
          )
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(icon: Icon(Icons.dashboard), text: 'Overview'),
            Tab(icon: Icon(Icons.person_add), text: 'Add User'),
            Tab(icon: Icon(Icons.list_alt), text: 'Network'),
            Tab(icon: Icon(Icons.warning), text: 'Fraud'),
            Tab(icon: Icon(Icons.report), text: 'Complaints'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildOverviewTab(),
          _buildAddUserTab(),
          _buildNetworkTab(),
          _buildFraudReportsTab(),
          _buildComplaintsTab(),
        ],
      ),
    );
  }

  Widget _buildOverviewTab() {
    final db = context.read<AppState>().database;
    
    return FutureBuilder(
      key: ValueKey(_refreshKey),
      future: Future.wait([
        db.getAllUsers(),
        db.getAllTransactions(),
      ]),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
        
        final users = snapshot.data![0] as List<User>;
        final transactions = snapshot.data![1] as List<Transaction>;
        
        final farmers = users.where((u) => u.role == 'farmer').toList();
        final dealers = users.where((u) => u.role == 'dealer').toList();
        final totalSales = transactions.fold(0.0, (sum, t) => sum + (t.quantityKg * t.pricePerKg));

        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Farmers Box
            _buildUserTypeCard(
              title: 'Farmers (किसान)',
              count: farmers.length,
              icon: Icons.agriculture,
              color: Colors.green,
              users: farmers,
            ),
            const SizedBox(height: 16),
            
            // Dealers Box
            _buildUserTypeCard(
              title: 'Wholesale Dealers (व्यापारी)',
              count: dealers.length,
              icon: Icons.store,
              color: Colors.blue,
              users: dealers,
            ),
            const SizedBox(height: 16),
            
            // Stats Row
            Row(
              children: [
                Expanded(
                  child: _buildMiniStatCard('Total Volume', '₹${totalSales.toStringAsFixed(0)}', Icons.currency_rupee, Colors.orange),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildMiniStatCard('Transactions', transactions.length.toString(), Icons.receipt_long, Colors.purple),
                ),
              ],
            ),
          ],
        );
      }
    );
  }

  Widget _buildUserTypeCard({
    required String title,
    required int count,
    required IconData icon,
    required Color color,
    required List<User> users,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _showUserListSheet(title, users, color),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 40),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text(
                      '$count registered',
                      style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.bold, color: color),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: Colors.grey[400], size: 32),
            ],
          ),
        ),
      ),
    );
  }

  void _showUserListSheet(String title, List<User> users, Color color) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Container(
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
                    Icon(users.isNotEmpty && users.first.role == 'farmer' ? Icons.agriculture : Icons.store, color: color),
                    const SizedBox(width: 12),
                    Text(title, style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: users.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.person_off, size: 64, color: Colors.grey[300]),
                            const SizedBox(height: 16),
                            Text('No users registered yet', style: TextStyle(color: Colors.grey[600])),
                          ],
                        ),
                      )
                    : ListView.builder(
                        itemCount: users.length,
                        itemBuilder: (context, index) {
                          final user = users[index];
                          return ListTile(
                            leading: CircleAvatar(
                              backgroundColor: color.withOpacity(0.1),
                              child: Text(user.name.isNotEmpty ? user.name[0].toUpperCase() : '?', 
                                          style: TextStyle(color: color, fontWeight: FontWeight.bold)),
                            ),
                            title: Text(user.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                            subtitle: Text('${user.phone} • ${user.district}'),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.history),
                                  onPressed: () => _showUserTransactions(user),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                                  onPressed: () => _showDeleteUserDialog(user, () {
                                    // Refresh the sheet and main view
                                    users.removeWhere((u) => u.id == user.id);
                                    setSheetState(() {});
                                    setState(() => _refreshKey++);
                                  }),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDeleteUserDialog(User user, VoidCallback onDeleted) {
    final db = context.read<AppState>().database;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.delete_forever, color: Colors.red),
            const SizedBox(width: 8),
            Text('Remove ${user.role == 'farmer' ? 'Farmer' : 'Dealer'}'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Are you sure you want to remove:'),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.red[100],
                    child: Text(user.name.isNotEmpty ? user.name[0] : '?'),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(user.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                        Text(user.phone, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text('This action cannot be undone.', 
                 style: TextStyle(color: Colors.red[700], fontSize: 12)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton.icon(
            onPressed: () async {
              await db.deleteUser(user.id);
              Navigator.pop(context);
              onDeleted();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${user.name} removed from system'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            icon: const Icon(Icons.delete),
            label: const Text('Remove'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  void _showUserTransactions(User user) {
    final db = context.read<AppState>().database;
    
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.6,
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
              child: Text('${user.name}\'s Transactions', 
                         style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const Divider(height: 1),
            Expanded(
              child: FutureBuilder<List<Transaction>>(
                future: user.role == 'farmer' 
                    ? db.getTransactionsForFarmer(user.id)
                    : db.getTransactionsForDealer(user.id),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
                  final txns = snapshot.data!;
                  
                  if (txns.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.receipt_long, size: 64, color: Colors.grey[300]),
                          const SizedBox(height: 16),
                          Text('No transactions yet', style: TextStyle(color: Colors.grey[600])),
                        ],
                      ),
                    );
                  }
                  
                  return ListView.builder(
                    itemCount: txns.length,
                    itemBuilder: (context, index) {
                      final txn = txns[index];
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundColor: _getStatusColor(txn.status).withOpacity(0.1),
                          child: Icon(_getStatusIcon(txn.status), color: _getStatusColor(txn.status)),
                        ),
                        title: Text('${txn.cropName} - ${txn.quantityKg} kg'),
                        subtitle: Text('₹${txn.pricePerKg}/kg • ${_formatDate(txn.requestDate)}'),
                        trailing: Chip(
                          label: Text(txn.status.toUpperCase(), style: const TextStyle(fontSize: 10)),
                          backgroundColor: _getStatusColor(txn.status).withOpacity(0.1),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'approved': return Colors.green;
      case 'rejected': return Colors.red;
      default: return Colors.orange;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'approved': return Icons.check_circle;
      case 'rejected': return Icons.cancel;
      default: return Icons.hourglass_empty;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Widget _buildMiniStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(value, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18)),
            Text(title, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildAddUserTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Register New Connection', style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          
          DropdownButtonFormField<String>(
            value: _selectedRole,
            decoration: const InputDecoration(labelText: 'Role', border: OutlineInputBorder()),
            items: const [
              DropdownMenuItem(value: 'farmer', child: Text('Farmer (किसान)')),
              DropdownMenuItem(value: 'dealer', child: Text('Dealer (व्यापारी)')),
            ],
            onChanged: (v) => setState(() => _selectedRole = v!),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(labelText: 'Full Name', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'Mobile Number', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _districtController,
            decoration: const InputDecoration(labelText: 'District / Location', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _submitUser,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black87,
                foregroundColor: Colors.white,
              ),
              child: const Text('Add User'),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _submitUser() async {
    if (_nameController.text.isEmpty || _phoneController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill name and phone number'), backgroundColor: Colors.red),
      );
      return;
    }
    
    final db = context.read<AppState>().database;
    
    try {
      await db.createUser(UsersCompanion(
        name: drift.Value(_nameController.text),
        phone: drift.Value(_phoneController.text),
        role: drift.Value(_selectedRole),
        district: drift.Value(_districtController.text.isEmpty ? 'Unknown' : _districtController.text),
        pin: const drift.Value("1234"),
      ));

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${_selectedRole == 'farmer' ? 'Farmer' : 'Dealer'} added successfully!'),
          backgroundColor: Colors.green,
        ),
      );
      
      // Clear form and refresh
      _nameController.clear();
      _phoneController.clear();
      _districtController.clear();
      
      // Trigger rebuild of Overview tab
      setState(() {
        _refreshKey++;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: Phone number may already exist'), backgroundColor: Colors.red),
      );
    }
  }

  Widget _buildNetworkTab() {
    final db = context.read<AppState>().database;
    
    return FutureBuilder(
      key: ValueKey(_refreshKey),
      future: Future.wait([
        db.getAllUsers(),
        db.getAllTransactions(),
      ]),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
        
        final users = snapshot.data![0] as List<User>;
        final transactions = snapshot.data![1] as List<Transaction>;
        
        final farmers = users.where((u) => u.role == 'farmer').toList();
        final dealers = users.where((u) => u.role == 'dealer').toList();
        
        return DefaultTabController(
          length: 2,
          child: Column(
            children: [
              Container(
                color: Colors.grey[100],
                child: TabBar(
                  labelColor: Colors.black87,
                  unselectedLabelColor: Colors.grey,
                  indicatorColor: Colors.black87,
                  tabs: [
                    Tab(text: 'Farmers (${farmers.length})'),
                    Tab(text: 'Dealers (${dealers.length})'),
                  ],
                ),
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    _buildUserListWithTransactions(farmers, transactions, Colors.green),
                    _buildUserListWithTransactions(dealers, transactions, Colors.blue),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildUserListWithTransactions(List<User> users, List<Transaction> allTransactions, Color color) {
    if (users.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person_off, size: 64, color: Colors.grey[300]),
            const SizedBox(height: 16),
            Text('No users registered', style: TextStyle(color: Colors.grey[600])),
          ],
        ),
      );
    }
    
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: users.length,
      itemBuilder: (context, index) {
        final user = users[index];
        
        // Get transactions for this user
        final userTxns = allTransactions.where((t) => 
          user.role == 'farmer' ? t.farmerId == user.id : t.dealerId == user.id
        ).toList();
        
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ExpansionTile(
            leading: CircleAvatar(
              backgroundColor: color.withOpacity(0.1),
              child: Text(user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                         style: TextStyle(color: color, fontWeight: FontWeight.bold)),
            ),
            title: Text(user.name, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text('${user.phone} • ${userTxns.length} transactions'),
            children: [
              if (userTxns.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text('No transactions yet', style: TextStyle(color: Colors.grey[500])),
                )
              else
                ...userTxns.take(5).map((txn) => ListTile(
                  dense: true,
                  leading: Icon(_getStatusIcon(txn.status), color: _getStatusColor(txn.status), size: 20),
                  title: Text('${txn.cropName} - ${txn.quantityKg} kg', style: const TextStyle(fontSize: 14)),
                  subtitle: Text('₹${txn.pricePerKg}/kg', style: const TextStyle(fontSize: 12)),
                  trailing: Text(txn.status, style: TextStyle(fontSize: 10, color: _getStatusColor(txn.status))),
                )),
              if (userTxns.length > 5)
                TextButton(
                  onPressed: () => _showUserTransactions(user),
                  child: Text('View all ${userTxns.length} transactions'),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFraudReportsTab() {
    final db = context.read<AppState>().database;
    
    return FutureBuilder<List<FraudReport>>(
      key: ValueKey(_refreshKey),
      future: db.getPendingFraudReports(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
        final reports = snapshot.data!;
        
        if (reports.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle, size: 80, color: Colors.green[300]),
                const SizedBox(height: 16),
                Text('No pending fraud reports', style: GoogleFonts.poppins(fontSize: 18, color: Colors.grey)),
                Text('All clear!', style: GoogleFonts.poppins(color: Colors.grey[500])),
              ],
            ),
          );
        }
        
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: reports.length,
          itemBuilder: (context, index) {
            final report = reports[index];
            
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              color: Colors.red[50],
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.red[100],
                          child: const Icon(Icons.warning, color: Colors.red),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              FutureBuilder<User?>(
                                future: db.getUserById(report.farmerId),
                                builder: (context, snapshot) {
                                  final farmerName = snapshot.data?.name ?? 'Farmer #${report.farmerId}';
                                  return Text(
                                    'Report against: $farmerName',
                                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                                  );
                                },
                              ),
                              FutureBuilder<User?>(
                                future: db.getUserById(report.dealerId),
                                builder: (context, snapshot) {
                                  final dealerName = snapshot.data?.name ?? 'Dealer #${report.dealerId}';
                                  return Text(
                                    'Reported by: $dealerName',
                                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    Text('Reason:', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.grey[700])),
                    const SizedBox(height: 4),
                    Text(report.reason, style: const TextStyle(fontSize: 14)),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () async {
                              await db.updateFraudReportStatus(report.id, 'dismissed');
                              setState(() => _refreshKey++);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Report dismissed'), backgroundColor: Colors.grey),
                              );
                            },
                            icon: const Icon(Icons.close),
                            label: const Text('Dismiss'),
                            style: OutlinedButton.styleFrom(foregroundColor: Colors.grey[700]),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () => _showRemoveFarmerDialog(report),
                            icon: const Icon(Icons.person_remove),
                            label: const Text('Remove Farmer'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showRemoveFarmerDialog(FraudReport report) {
    final db = context.read<AppState>().database;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.warning, color: Colors.red),
            SizedBox(width: 8),
            Text('Remove Farmer'),
          ],
        ),
        content: FutureBuilder<User?>(
          future: db.getUserById(report.farmerId),
          builder: (context, snapshot) {
            final farmerName = snapshot.data?.name ?? 'Farmer #${report.farmerId}';
            return Text('Are you sure you want to permanently remove "$farmerName" from the system? This action cannot be undone.');
          },
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              await db.deleteUser(report.farmerId);
              await db.updateFraudReportStatus(report.id, 'resolved');
              Navigator.pop(context);
              setState(() => _refreshKey++);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Farmer removed from system'), backgroundColor: Colors.red),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
  }

  Widget _buildComplaintsTab() {
    final db = context.read<AppState>().database;
    
    return FutureBuilder<List<Complaint>>(
      key: ValueKey(_refreshKey),
      future: db.getPendingComplaints(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
        final complaints = snapshot.data!;
        
        if (complaints.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle, size: 80, color: Colors.green[300]),
                const SizedBox(height: 16),
                Text('No pending complaints', style: GoogleFonts.poppins(fontSize: 18, color: Colors.grey)),
              ],
            ),
          );
        }
        
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: complaints.length,
          itemBuilder: (context, index) {
            final complaint = complaints[index];
            
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              color: Colors.orange[50],
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.orange[100],
                          child: const Icon(Icons.report, color: Colors.orange),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              FutureBuilder<User?>(
                                future: db.getUserById(complaint.userId),
                                builder: (context, snapshot) {
                                  final userName = snapshot.data?.name ?? 'User #${complaint.userId}';
                                  final userRole = snapshot.data?.role ?? 'farmer';
                                  return Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(userName, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                                      Text('Role: $userRole', style: TextStyle(color: Colors.grey[600], fontSize: 11)),
                                    ],
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.orange[200],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(complaint.category.toUpperCase(),
                              style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.orange[800])),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    Text(complaint.description, style: const TextStyle(fontSize: 14)),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () async {
                              await db.updateComplaintStatus(complaint.id, 'dismissed');
                              setState(() => _refreshKey++);
                            },
                            icon: const Icon(Icons.close),
                            label: const Text('Dismiss'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () async {
                              await db.updateComplaintStatus(complaint.id, 'resolved');
                              setState(() => _refreshKey++);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Complaint resolved'), backgroundColor: Colors.green),
                              );
                            },
                            icon: const Icon(Icons.check),
                            label: const Text('Resolve'),
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          onPressed: () => _showRemoveUserDialog(complaint.userId),
                          icon: const Icon(Icons.person_remove, color: Colors.red),
                          tooltip: 'Remove User',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showRemoveUserDialog(int userId) {
    final db = context.read<AppState>().database;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.warning, color: Colors.red),
            SizedBox(width: 8),
            Text('Remove User'),
          ],
        ),
        content: FutureBuilder<User?>(
          future: db.getUserById(userId),
          builder: (context, snapshot) {
            if (!snapshot.hasData) return const CircularProgressIndicator();
            final user = snapshot.data!;
            return Text('Remove "${user.name}" (${user.role})? This action cannot be undone.');
          },
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              await db.deleteUser(userId);
              Navigator.pop(context);
              setState(() => _refreshKey++);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('User removed from system'), backgroundColor: Colors.red),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
  }
}


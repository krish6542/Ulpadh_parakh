import 'package:flutter/material.dart';
import 'package:drift/drift.dart' as drift;
import 'database.dart';
import '../models/produce_item.dart';
import '../utils/decision_engine.dart';

/// App State Provider - Central state management
class AppState extends ChangeNotifier {
  final AppDatabase _db = AppDatabase();
  
  // Current scan state
  ProduceItem? _currentScan;
  DecisionResult? _currentDecision;
  bool _isScanning = false;
  bool _isProcessing = false;
  
  // Scan history
  List<ScannedItem> _scanHistory = [];
  bool _isLoadingHistory = false;
  
  // Market data
  Map<String, double> _cachedPrices = {};
  bool _isOnline = true;
  
  // User (hardcoded for hackathon)
  // User State
  User? _currentUser;
  
  // Dealer State
  List<Transaction> _dealerRequests = [];
  List<DealerItem> _dealerInventory = [];
  
  // Farmer State
  List<Transaction> _farmerRequests = [];

  // ============ GETTERS ============
  
  User? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  String get userName => _currentUser?.name ?? "Guest";
  String get userDistrict => _currentUser?.district ?? "Pune";
  
  List<Transaction> get dealerRequests => _dealerRequests;
  List<DealerItem> get dealerInventory => _dealerInventory;
  List<Transaction> get farmerRequests => _farmerRequests;
  
  ProduceItem? get currentScan => _currentScan;
  DecisionResult? get currentDecision => _currentDecision;
  bool get isScanning => _isScanning;
  bool get isProcessing => _isProcessing;
  List<ScannedItem> get scanHistory => _scanHistory;
  bool get isLoadingHistory => _isLoadingHistory;
  bool get isOnline => _isOnline;
  AppDatabase get database => _db;

  // ============ SCAN OPERATIONS ============

  /// Start scanning mode
  void startScanning() {
    _isScanning = true;
    notifyListeners();
  }

  /// Stop scanning mode
  void stopScanning() {
    _isScanning = false;
    notifyListeners();
  }

  /// Set processing state (during ML inference)
  void setProcessing(bool value) {
    _isProcessing = value;
    notifyListeners();
  }

  /// Update current scan result
  void setCurrentScan(ProduceItem item) {
    _currentScan = item;
    _currentDecision = DecisionEngine.getRecommendation(item);
    notifyListeners();
  }

  /// Save current scan to database
  Future<void> saveCurrentScan() async {
    if (_currentScan == null || _currentDecision == null) return;

    final scan = ScannedItemsCompanion.insert(
      cropName: _currentScan!.name,
      freshnessScore: _currentScan!.freshnessScore,
      qualityLabel: _currentScan!.freshnessLabel,
      currentMarketPrice: _currentScan!.currentMarketPrice,
      predictedFuturePrice: _currentScan!.futureMarketPrice,
      storageCostPerDay: _currentScan!.storageCost,
      shelfLifeDays: _currentScan!.predictedShelfLife,
      recommendation: _currentDecision!.recommendation,
      profitGain: _currentDecision!.profitGain,
      scannedAt: DateTime.now(),
    );

    await _db.insertScan(scan);
    await loadScanHistory();
  }

  /// Clear current scan
  void clearCurrentScan() {
    _currentScan = null;
    _currentDecision = null;
    notifyListeners();
  }

  // ============ HISTORY OPERATIONS ============

  /// Load scan history from database
  Future<void> loadScanHistory() async {
    _isLoadingHistory = true;
    notifyListeners();

    try {
      _scanHistory = await _db.getRecentScans(limit: 20);
    } catch (e) {
      debugPrint('Error loading scan history: $e');
      _scanHistory = [];
    }

    _isLoadingHistory = false;
    notifyListeners();
  }

  /// Delete a scan from history
  Future<void> deleteScan(int id) async {
    await _db.deleteScan(id);
    await loadScanHistory();
  }

  // ============ NETWORK OPERATIONS ============

  /// Update online/offline status
  void setOnlineStatus(bool online) {
    _isOnline = online;
    notifyListeners();
  }

  /// Cache a market price
  void cachePrice(String crop, double price) {
    _cachedPrices[crop.toLowerCase()] = price;
  }

  /// Get cached price
  double? getCachedPrice(String crop) {
    return _cachedPrices[crop.toLowerCase()];
  }

  // ============ USER AUTH ============

  Future<bool> login(String phone, String role) async {
    final user = await _db.getUserByPhone(phone);
    if (user != null && user.role == role) {
      _currentUser = user;
      notifyListeners();
      
      if (role == 'dealer') {
        await fetchDealerData();
      } else if (role == 'farmer') {
        await fetchFarmerData();
      }
      return true;
    }
    return false;
  }
  
  Future<void> logout() async {
    _currentUser = null;
    _dealerRequests = [];
    _dealerInventory = [];
    _farmerRequests = [];
    notifyListeners();
  }

  Future<void> registerUser(String name, String phone, String role, String district) async {
    await _db.createUser(UsersCompanion(
      name: drift.Value(name),
      phone: drift.Value(phone),
      role: drift.Value(role),
      district: drift.Value(district),
      pin: const drift.Value("1234"),
    ));
  }

  // ============ DEALER OPERATIONS ============

  Future<void> fetchDealerData() async {
    if (_currentUser == null) return;
    _dealerRequests = await _db.getTransactionsForDealer(_currentUser!.id);
    _dealerInventory = await _db.getDealerInventory(_currentUser!.id);
    notifyListeners();
  }

  Future<void> approveRequest(int requestId) async {
    // 1. Update status
    await _db.updateTransactionStatus(requestId, 'approved');
    
    // 2. Add to inventory
    // Ideally we should fetch the transaction details first within a transaction block
    // For now we re-fetch to keep it simple
    await fetchDealerData();
    var requests = await _db.getTransactionsForDealer(_currentUser!.id);
    var request = requests.firstWhere((r) => r.id == requestId);

    // Update inventory
    await _db.addToInventory(DealerInventoryCompanion(
      dealerId: drift.Value(_currentUser!.id),
      cropName: drift.Value(request.cropName),
      quantityKg: drift.Value(request.quantityKg),
      lastUpdated: drift.Value(DateTime.now()),
    ));
    
    await fetchDealerData();
  }

  // ============ FARMER OPERATIONS ============

  Future<void> fetchFarmerData() async {
    if (_currentUser == null) return;
    _farmerRequests = await _db.getTransactionsForFarmer(_currentUser!.id);
    notifyListeners();
  }

  Future<void> createRequest(int dealerId, String crop, double qty, double price) async {
    if (_currentUser == null) return;
    
    await _db.createTransaction(TransactionsCompanion(
      farmerId: drift.Value(_currentUser!.id),
      dealerId: drift.Value(dealerId),
      cropName: drift.Value(crop),
      quantityKg: drift.Value(qty),
      pricePerKg: drift.Value(price),
      status: const drift.Value('pending'),
      requestDate: drift.Value(DateTime.now()),
    ));
    
    await fetchFarmerData();
  }
  
  Future<List<User>> getAvailableDealers() async {
    return _db.getAllDealers();
  }

  // ============ CLEANUP ============

  @override
  void dispose() {
    _db.close();
    super.dispose();
  }
}

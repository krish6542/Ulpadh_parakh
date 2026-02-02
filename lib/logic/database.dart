import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'database.g.dart';

/// Scanned Items Table - Stores offline scan history
@DataClassName('ScannedItem')
class ScannedItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get cropName => text()();
  IntColumn get freshnessScore => integer()(); // 0-100
  TextColumn get qualityLabel => text()(); // Fresh, Stale
  RealColumn get currentMarketPrice => real()();
  RealColumn get predictedFuturePrice => real()();
  RealColumn get storageCostPerDay => real()();
  IntColumn get shelfLifeDays => integer()();
  TextColumn get recommendation => text()(); // STORE or SELL
  RealColumn get profitGain => real()();
  DateTimeColumn get scannedAt => dateTime()();
  TextColumn get imagePath => text().nullable()();
}

/// Cached Market Prices - For offline access
@DataClassName('CachedPrice')
class CachedPrices extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get cropName => text()();
  TextColumn get district => text()();
  RealColumn get minPrice => real()();
  RealColumn get maxPrice => real()();
  RealColumn get modalPrice => real()();
  DateTimeColumn get fetchedAt => dateTime()();
  BoolColumn get isStale => boolean().withDefault(const Constant(false))();
}

/// Users Table - Stores user profiles (Farmer, Dealer, Admin)
@DataClassName('User')
class Users extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get phone => text().unique()(); // Used for login
  TextColumn get role => text()(); // 'farmer', 'dealer', 'admin'
  TextColumn get district => text()();
  TextColumn get pin => text()(); // Simple PIN for auth
  TextColumn get category => text().withDefault(const Constant('B'))(); // Dealer category: A, B, C, D
}

/// Dealer Inventory Table - Tracks stock for wholesale dealers
@DataClassName('DealerItem')
class DealerInventory extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get dealerId => integer().references(Users, #id)();
  TextColumn get cropName => text()();
  RealColumn get quantityKg => real()();
  RealColumn get capacityKg => real().withDefault(const Constant(1000.0))(); // Max storage capacity
  TextColumn get location => text().withDefault(const Constant('Warehouse'))(); // Storage location
  DateTimeColumn get lastUpdated => dateTime()();
}

/// Transactions Table - Requests between Farmer and Dealer
@DataClassName('Transaction')
class Transactions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get farmerId => integer().references(Users, #id)();
  IntColumn get dealerId => integer().references(Users, #id)();
  TextColumn get cropName => text()();
  RealColumn get quantityKg => real()();
  RealColumn get pricePerKg => real()();
  TextColumn get status => text()(); // 'pending', 'approved', 'rejected', 'cancelled', 'fraudulent'
  DateTimeColumn get requestDate => dateTime()();
  DateTimeColumn get completionDate => dateTime().nullable()();
}

/// Fraud Reports Table - Reports from dealers about fraudulent farmers
@DataClassName('FraudReport')
class FraudReports extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get farmerId => integer().references(Users, #id)();
  IntColumn get dealerId => integer().references(Users, #id)();
  IntColumn get transactionId => integer().references(Transactions, #id)();
  TextColumn get reason => text()();
  TextColumn get status => text().withDefault(const Constant('pending'))(); // 'pending', 'resolved', 'dismissed'
  DateTimeColumn get reportedAt => dateTime()();
}

/// Complaints Table - Farmer complaints to admin
@DataClassName('Complaint')
class Complaints extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get userId => integer().references(Users, #id)();
  TextColumn get category => text()(); // 'dealer', 'price', 'quality', 'other'
  TextColumn get description => text()();
  TextColumn get status => text().withDefault(const Constant('pending'))(); // 'pending', 'resolved', 'dismissed'
  DateTimeColumn get createdAt => dateTime()();
}

/// App Database - Main database class
@DriftDatabase(tables: [ScannedItems, CachedPrices, Users, DealerInventory, Transactions, FraudReports, Complaints])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 6;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      // Handle migration from v1 to v2
      if (from < 2) {
        await m.createTable(users);
        await m.createTable(dealerInventory);
        await m.createTable(transactions);
      }
      // Handle migration from v2 to v3 - add capacity and location
      if (from < 3) {
        await m.addColumn(dealerInventory, dealerInventory.capacityKg);
        await m.addColumn(dealerInventory, dealerInventory.location);
      }
      // Handle migration from v3 to v4 - add fraud reports
      if (from < 4) {
        await m.createTable(fraudReports);
      }
      // Handle migration from v4 to v5 - add complaints
      if (from < 5) {
        await m.createTable(complaints);
      }
      // Handle migration from v5 to v6 - add dealer category
      if (from < 6) {
        await m.addColumn(users, users.category);
      }
    },
  );

  // ============ SCANNED ITEMS OPERATIONS ============

  /// Insert a new scan result
  Future<int> insertScan(ScannedItemsCompanion scan) {
    return into(scannedItems).insert(scan);
  }

  /// Get all scans, most recent first
  Future<List<ScannedItem>> getAllScans() {
    return (select(scannedItems)
          ..orderBy([(t) => OrderingTerm.desc(t.scannedAt)]))
        .get();
  }

  /// Get recent scans (last 10)
  Future<List<ScannedItem>> getRecentScans({int limit = 10}) {
    return (select(scannedItems)
          ..orderBy([(t) => OrderingTerm.desc(t.scannedAt)])
          ..limit(limit))
        .get();
  }

  /// Get scans for a specific crop
  Future<List<ScannedItem>> getScansForCrop(String cropName) {
    return (select(scannedItems)
          ..where((t) => t.cropName.equals(cropName))
          ..orderBy([(t) => OrderingTerm.desc(t.scannedAt)]))
        .get();
  }

  /// Delete a scan by ID
  Future<int> deleteScan(int id) {
    return (delete(scannedItems)..where((t) => t.id.equals(id))).go();
  }

  /// Clear all scan history
  Future<int> clearAllScans() {
    return delete(scannedItems).go();
  }

  // ============ CACHED PRICES OPERATIONS ============

  /// Insert or update cached price
  Future<void> upsertCachedPrice(CachedPricesCompanion price) async {
    await into(cachedPrices).insertOnConflictUpdate(price);
  }

  /// Get cached price for crop and district
  Future<CachedPrice?> getCachedPrice(String cropName, String district) {
    return (select(cachedPrices)
          ..where((t) => t.cropName.equals(cropName) & t.district.equals(district)))
        .getSingleOrNull();
  }

  /// Get all cached prices
  Future<List<CachedPrice>> getAllCachedPrices() {
    return select(cachedPrices).get();
  }

  /// Mark all prices as stale (for refresh)
  Future<int> markPricesStale() {
    return (update(cachedPrices)
          ..where((t) => t.isStale.equals(false)))
        .write(const CachedPricesCompanion(isStale: Value(true)));
  }

  /// Clear old cached prices (older than 7 days)
  Future<int> clearOldPrices() {
    final cutoff = DateTime.now().subtract(const Duration(days: 7));
    return (delete(cachedPrices)..where((t) => t.fetchedAt.isSmallerThanValue(cutoff))).go();
  }

  // ============ USER OPERATIONS ============

  /// Create a new user
  Future<int> createUser(UsersCompanion user) {
    return into(users).insert(user);
  }

  /// Get user by phone (for login)
  Future<User?> getUserByPhone(String phone) {
    return (select(users)..where((t) => t.phone.equals(phone))).getSingleOrNull();
  }
  
  /// Get user by ID
  Future<User?> getUserById(int id) {
    return (select(users)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  /// Get all users with specific role
  Future<List<User>> getUsersByRole(String role) {
    return (select(users)..where((t) => t.role.equals(role))).get();
  }
  
  /// Get all dealers
  Future<List<User>> getAllDealers() {
    return getUsersByRole('dealer');
  }

  /// Get dealers by category (A, B, C, D)
  Future<List<User>> getDealersByCategory(String category) {
    return (select(users)
          ..where((t) => t.role.equals('dealer') & t.category.equals(category)))
        .get();
  }

  /// Get dealers by district and category
  Future<List<User>> getDealersByDistrictAndCategory(String district, String category) {
    return (select(users)
          ..where((t) => t.role.equals('dealer') & 
                        t.district.equals(district) & 
                        t.category.equals(category)))
        .get();
  }

  /// Update dealer category
  Future<void> updateDealerCategory(int dealerId, String category) {
    return (update(users)..where((t) => t.id.equals(dealerId)))
        .write(UsersCompanion(category: Value(category)));
  }

  // ============ TRANSACTION OPERATIONS ============

  /// Create a new transaction request
  Future<int> createTransaction(TransactionsCompanion transaction) {
    return into(transactions).insert(transaction);
  }

  /// Get transactions for a farmer
  Future<List<Transaction>> getTransactionsForFarmer(int farmerId) {
    return (select(transactions)
          ..where((t) => t.farmerId.equals(farmerId))
          ..orderBy([(t) => OrderingTerm.desc(t.requestDate)]))
        .get();
  }

  /// Get transactions for a dealer
  Future<List<Transaction>> getTransactionsForDealer(int dealerId) {
    return (select(transactions)
          ..where((t) => t.dealerId.equals(dealerId))
          ..orderBy([(t) => OrderingTerm.desc(t.requestDate)]))
        .get();
  }

  /// Update transaction status
  Future<void> updateTransactionStatus(int id, String status) {
    return (update(transactions)..where((t) => t.id.equals(id)))
        .write(TransactionsCompanion(status: Value(status)));
  }

  // ============ INVENTORY OPERATIONS ============

  /// Get inventory for a dealer
  Future<List<DealerItem>> getDealerInventory(int dealerId) {
    return (select(dealerInventory)..where((t) => t.dealerId.equals(dealerId))).get();
  }

  /// Add item to dealer inventory
  Future<void> addToInventory(DealerInventoryCompanion item) async {
    // Check if item exists
    final existing = await (select(dealerInventory)
          ..where((t) => t.dealerId.equals(item.dealerId.value) & 
                        t.cropName.equals(item.cropName.value)))
        .getSingleOrNull();

    if (existing != null) {
      // Update quantity
      await (update(dealerInventory)..where((t) => t.id.equals(existing.id)))
          .write(DealerInventoryCompanion(
            quantityKg: Value(existing.quantityKg + item.quantityKg.value),
            lastUpdated: Value(DateTime.now()),
          ));
    } else {
      // Insert new
      await into(dealerInventory).insert(item);
    }
  }

  // ============ ADDITIONAL HELPERS ============

  /// Get all users
  Future<List<User>> getAllUsers() {
    return select(users).get();
  }

  /// Get all farmers
  Future<List<User>> getAllFarmers() {
    return getUsersByRole('farmer');
  }

  /// Get all transactions
  Future<List<Transaction>> getAllTransactions() {
    return (select(transactions)
          ..orderBy([(t) => OrderingTerm.desc(t.requestDate)]))
        .get();
  }

  /// Update inventory settings (capacity and location)
  Future<void> updateInventorySettings(int id, double capacity, String location) async {
    await (update(dealerInventory)..where((t) => t.id.equals(id)))
        .write(DealerInventoryCompanion(
          capacityKg: Value(capacity),
          location: Value(location),
          lastUpdated: Value(DateTime.now()),
        ));
  }

  /// Get dealers by district (for nearby dealer filtering)
  Future<List<User>> getDealersByDistrict(String district) {
    return (select(users)
          ..where((t) => t.role.equals('dealer') & t.district.equals(district)))
        .get();
  }

  // ============ FRAUD REPORT OPERATIONS ============

  /// Create a fraud report
  Future<int> createFraudReport(FraudReportsCompanion report) {
    return into(fraudReports).insert(report);
  }

  /// Get all pending fraud reports (for admin)
  Future<List<FraudReport>> getPendingFraudReports() {
    return (select(fraudReports)
          ..where((t) => t.status.equals('pending'))
          ..orderBy([(t) => OrderingTerm.desc(t.reportedAt)]))
        .get();
  }

  /// Update fraud report status
  Future<void> updateFraudReportStatus(int id, String status) {
    return (update(fraudReports)..where((t) => t.id.equals(id)))
        .write(FraudReportsCompanion(status: Value(status)));
  }

  /// Delete a user (for admin to remove fraudulent farmer)
  Future<int> deleteUser(int id) {
    return (delete(users)..where((t) => t.id.equals(id))).go();
  }

  /// Cancel transaction and subtract from inventory
  Future<void> cancelTransactionAndSubtract(int transactionId, int dealerId, String cropName, double qty) async {
    // Update transaction status
    await updateTransactionStatus(transactionId, 'cancelled');
    
    // Subtract from inventory
    final existing = await (select(dealerInventory)
          ..where((t) => t.dealerId.equals(dealerId) & t.cropName.equals(cropName)))
        .getSingleOrNull();
    
    if (existing != null) {
      final newQty = (existing.quantityKg - qty).clamp(0.0, double.infinity);
      await (update(dealerInventory)..where((t) => t.id.equals(existing.id)))
          .write(DealerInventoryCompanion(
            quantityKg: Value(newQty),
            lastUpdated: Value(DateTime.now()),
          ));
    }
  }

  // ============ COMPLAINT OPERATIONS ============

  /// Create a complaint
  Future<int> createComplaint(ComplaintsCompanion complaint) {
    return into(complaints).insert(complaint);
  }

  /// Get all pending complaints (for admin)
  Future<List<Complaint>> getPendingComplaints() {
    return (select(complaints)
          ..where((t) => t.status.equals('pending'))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  /// Update complaint status
  Future<void> updateComplaintStatus(int id, String status) {
    return (update(complaints)..where((t) => t.id.equals(id)))
        .write(ComplaintsCompanion(status: Value(status)));
  }
}

/// Open database connection
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'fasal_parakh.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}

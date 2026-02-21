import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('bikehub.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    // For Windows, use getApplicationSupportDirectory
    final appDir = await getApplicationSupportDirectory();
    final dbPath = join(appDir.path, filePath);

    // Ensure the directory exists
    if (!await Directory(appDir.path).exists()) {
      await Directory(appDir.path).create(recursive: true);
    }

    return await databaseFactoryFfi.openDatabase(
      dbPath,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: _createDB,
        onConfigure: _onConfigure,
      ),
    );
  }

  Future _onConfigure(Database db) async {
    // Enable foreign keys
    await db.execute('PRAGMA foreign_keys = ON');
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const numType = 'REAL NOT NULL';
    const intType = 'INTEGER NOT NULL';
    const textTypeNull = 'TEXT';
    const numTypeNull = 'REAL';

    await db.execute('''
      CREATE TABLE users (
        id $idType,
        name $textType,
        email $textType UNIQUE,
        password_hash $textType,
        role $textType,
        created_at $textType
      )
    ''');

    await db.execute('''
      CREATE TABLE sellers (
        id $idType,
        name $textType,
        phone $textType,
        address $textTypeNull,
        nid $textTypeNull,
        created_at $textType
      )
    ''');

    await db.execute('''
      CREATE TABLE bikes (
        id $idType,
        brand $textType,
        model $textType,
        year $intType,
        color $textTypeNull,
        registration_no $textType UNIQUE,
        engine_no $textTypeNull,
        chassis_no $textTypeNull,
        purchase_price $numType,
        purchase_date $textType,
        seller_id INTEGER,
        initial_condition_notes $textTypeNull,
        status $textType,
        image_path $textTypeNull,
        FOREIGN KEY (seller_id) REFERENCES sellers (id) ON DELETE SET NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE expenses (
        id $idType,
        bike_id INTEGER NOT NULL,
        expense_type $textType,
        description $textTypeNull,
        amount $numType,
        expense_date $textType,
        FOREIGN KEY (bike_id) REFERENCES bikes (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE customers (
        id $idType,
        name $textType,
        phone $textType,
        address $textTypeNull,
        nid $textTypeNull,
        created_at $textType
      )
    ''');

    await db.execute('''
      CREATE TABLE sales (
        id $idType,
        bike_id INTEGER NOT NULL UNIQUE,
        customer_id INTEGER NOT NULL,
        selling_price $numType,
        total_investment_snapshot $numType,
        total_profit $numType,
        payment_type $textType,
        advance_paid $numTypeNull,
        discount $numTypeNull,
        sale_date $textType,
        created_by INTEGER,
        FOREIGN KEY (bike_id) REFERENCES bikes (id) ON DELETE RESTRICT,
        FOREIGN KEY (customer_id) REFERENCES customers (id) ON DELETE RESTRICT,
        FOREIGN KEY (created_by) REFERENCES users (id) ON DELETE SET NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE installments (
        id $idType,
        sale_id INTEGER NOT NULL,
        installment_no $intType,
        due_date $textType,
        amount $numType,
        paid_status $textType,
        paid_date $textTypeNull,
        FOREIGN KEY (sale_id) REFERENCES sales (id) ON DELETE CASCADE
      )
    ''');
    
    // Seed initial admin user if needed, or handle it via logic.
    // We'll create a default admin right here to allow login.
    // 'admin123' hash using SHA256 (pre-calculated for simplicity or we do it in dart)
    // Actually, safer to let the app initialize it if no users exist.
  }

  Future<void> close() async {
    final db = await instance.database;
    db.close();
  }
}

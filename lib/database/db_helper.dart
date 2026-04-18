import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/transaction_model.dart';

class DbHelper {
  static final DbHelper instance = DbHelper._init();
  static Database? _database;

  DbHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('expenser.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 3,
      onCreate: _createDB,
      onUpgrade: _upgradeDB,
    );
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const numType = 'REAL NOT NULL';
    const boolType = 'INTEGER NOT NULL';
    const textType = 'TEXT NOT NULL';
    const nullTextType = 'TEXT';

    await db.execute('''
CREATE TABLE transactions (
  id $idType,
  amount $numType,
  isIncome $boolType,
  label $textType,
  date $textType,
  description $nullTextType
  )
''');

    await db.execute('''
CREATE TABLE category_budgets (
  category TEXT PRIMARY KEY,
  limit_amount REAL NOT NULL
  )
''');
  }

  Future _upgradeDB(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('ALTER TABLE transactions ADD COLUMN description TEXT');
    }
    if (oldVersion < 3) {
      await db.execute('''
        CREATE TABLE category_budgets (
          category TEXT PRIMARY KEY,
          limit_amount REAL NOT NULL
        )
      ''');
    }
  }

  Future<Map<String, double>> readAllBudgets() async {
    final db = await instance.database;
    final result = await db.query('category_budgets');
    Map<String, double> budgets = {};
    for (var row in result) {
      budgets[row['category'] as String] = row['limit_amount'] as double;
    }
    return budgets;
  }

  Future<void> setBudget(String category, double limitAmount) async {
    final db = await instance.database;
    await db.insert('category_budgets', {'category': category, 'limit_amount': limitAmount}, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<TransactionModel> insert(TransactionModel transaction) async {
    final db = await instance.database;
    final id = await db.insert('transactions', transaction.toMap());
    return TransactionModel(
      id: id,
      amount: transaction.amount,
      isIncome: transaction.isIncome,
      label: transaction.label,
      date: transaction.date,
      description: transaction.description,
    );
  }

  Future<List<TransactionModel>> readAllTransactions() async {
    final db = await instance.database;
    const orderBy = 'date DESC';
    final result = await db.query('transactions', orderBy: orderBy);
    return result.map((json) => TransactionModel.fromMap(json)).toList();
  }

  Future<int> update(TransactionModel transaction) async {
    final db = await instance.database;
    return await db.update(
      'transactions',
      transaction.toMap(),
      where: 'id = ?',
      whereArgs: [transaction.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await instance.database;
    return await db.delete(
      'transactions',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}

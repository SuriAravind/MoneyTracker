import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart'; // For kIsWeb
import '../models/transaction_model.dart';
import '../database/db_helper.dart';
import 'package:intl/intl.dart';

enum FilterMode { daily, monthly, yearly }

class PeriodSummary {
  final String title;
  final double income;
  final double expense;

  PeriodSummary({required this.title, required this.income, required this.expense});
  double get balance => income - expense;
}

class TransactionProvider with ChangeNotifier {
  List<TransactionModel> _transactions = [];
  FilterMode _mode = FilterMode.daily;
  String _categoryFilter = 'All';
  String _selectedYear = DateTime.now().year.toString();

  // Web-only in-memory storage (since sqflite is mobile-only by default)
  final List<TransactionModel> _webTransactions = [];
  int _webIdCounter = 1;
  final Map<String, double> _webCategoryLimits = {};

  FilterMode get mode => _mode;
  String get categoryFilter => _categoryFilter;
  String get selectedYear => _selectedYear;
  Map<String, double> categoryLimits = {};

  void setCategoryFilter(String filter) {
    _categoryFilter = filter;
    notifyListeners();
  }

  // Get available distinct categories from current data
  List<String> get availableCategories {
    final labels = _transactions.map((e) => e.label).toSet().toList();
    labels.sort();
    return ['All', ...labels];
  }

  // Get available years for the monthly aggregation filter
  List<String> get availableYears {
    final years = _transactions.map((e) => DateFormat('yyyy').format(e.date)).toSet().toList();
    years.sort((a, b) => b.compareTo(a)); // Newest first
    if (!years.contains(DateTime.now().year.toString())) {
       years.insert(0, DateTime.now().year.toString());
    }
    return years;
  }

  void setSelectedYear(String year) {
    _selectedYear = year;
    notifyListeners();
  }

  // Internal helper to apply category constraint
  List<TransactionModel> get _filteredTransactions {
    if (_categoryFilter == 'All') return _transactions;
    return _transactions.where((tx) => tx.label == _categoryFilter).toList();
  }

  // Always return all filtered transactions for the 'Daily' view (which shows the raw list)
  List<TransactionModel> get transactions => _filteredTransactions;

  // Grand totals based on applied filters
  double get totalIncome => _filteredTransactions
      .where((tx) => tx.isIncome)
      .fold(0.0, (sum, tx) => sum + tx.amount);

  double get totalExpense => _filteredTransactions
      .where((tx) => !tx.isIncome)
      .fold(0.0, (sum, tx) => sum + tx.amount);

  // Grouped by Month (e.g., "January 2026") bounded by selected year filter
  List<PeriodSummary> get monthlySummaries {
    final Map<String, PeriodSummary> mapped = {};
    for (var tx in _filteredTransactions) {
      if (DateFormat('yyyy').format(tx.date) != _selectedYear) continue;
      final key = DateFormat('MMMM yyyy').format(tx.date);
      if (!mapped.containsKey(key)) {
        mapped[key] = PeriodSummary(title: key, income: 0, expense: 0);
      }
      final current = mapped[key]!;
      mapped[key] = PeriodSummary(
        title: key,
        income: current.income + (tx.isIncome ? tx.amount : 0),
        expense: current.expense + (!tx.isIncome ? tx.amount : 0),
      );
    }
    // Return in order they appear (newest first based on sorted transactions)
    return mapped.values.toList();
  }

  // Grouped by Year (e.g., "2026")
  List<PeriodSummary> get yearlySummaries {
    final Map<String, PeriodSummary> mapped = {};
    for (var tx in _filteredTransactions) {
      final key = DateFormat('yyyy').format(tx.date);
      if (!mapped.containsKey(key)) {
        mapped[key] = PeriodSummary(title: key, income: 0, expense: 0);
      }
      final current = mapped[key]!;
      mapped[key] = PeriodSummary(
        title: key,
        income: current.income + (tx.isIncome ? tx.amount : 0),
        expense: current.expense + (!tx.isIncome ? tx.amount : 0),
      );
    }
    return mapped.values.toList();
  }

  TransactionProvider() {
    loadTransactions();
  }

  Future<void> loadTransactions() async {
    if (kIsWeb) {
      // Return reversed list so newest is on top, matching SQL 'ORDER BY date DESC'
      var sorted = List<TransactionModel>.from(_webTransactions);
      sorted.sort((a, b) => b.date.compareTo(a.date));
      _transactions = sorted;
      categoryLimits = Map.from(_webCategoryLimits);
    } else {
      _transactions = await DbHelper.instance.readAllTransactions();
      categoryLimits = await DbHelper.instance.readAllBudgets();
    }
    
    // Ensure active filter is still valid, else reset to All
    if (_categoryFilter != 'All' && !_transactions.any((tx) => tx.label == _categoryFilter)) {
      _categoryFilter = 'All';
    }
    notifyListeners();
  }

  Future<void> setCategoryLimit(String category, double limit) async {
    if (kIsWeb) {
      _webCategoryLimits[category] = limit;
    } else {
      await DbHelper.instance.setBudget(category, limit);
    }
    await loadTransactions();
  }

  Future<void> addTransaction(TransactionModel tx) async {
    if (kIsWeb) {
      final newTx = TransactionModel(
        id: _webIdCounter++,
        amount: tx.amount,
        isIncome: tx.isIncome,
        label: tx.label,
        date: tx.date,
        description: tx.description,
      );
      _webTransactions.add(newTx);
      await loadTransactions();
    } else {
      await DbHelper.instance.insert(tx);
      await loadTransactions();
    }
  }

  Future<void> deleteTransaction(int id) async {
    if (kIsWeb) {
      _webTransactions.removeWhere((tx) => tx.id == id);
      await loadTransactions();
    } else {
      await DbHelper.instance.delete(id);
      await loadTransactions();
    }
  }

  Future<void> updateTransaction(TransactionModel tx) async {
    if (kIsWeb) {
      final index = _webTransactions.indexWhere((t) => t.id == tx.id);
      if (index >= 0) {
        _webTransactions[index] = tx;
      }
      await loadTransactions();
    } else {
      await DbHelper.instance.update(tx);
      await loadTransactions();
    }
  }

  void setMode(FilterMode mode) {
    _mode = mode;
    notifyListeners();
  }
}

enum TransactionMenuAction { edit, delete }

class TransactionModel {
  final int? id;
  final double amount;
  final bool isIncome;
  final String label;
  final DateTime date;
  final String? description;

  TransactionModel({
    this.id,
    required this.amount,
    required this.isIncome,
    required this.label,
    required this.date,
    this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'amount': amount,
      'isIncome': isIncome ? 1 : 0,
      'label': label,
      'date': date.toIso8601String(),
      'description': description,
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'],
      amount: map['amount'],
      isIncome: map['isIncome'] == 1,
      label: map['label'],
      date: DateTime.parse(map['date']),
      description: map['description'],
    );
  }
}

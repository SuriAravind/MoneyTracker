import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/transaction_model.dart';
import 'package:provider/provider.dart';
import '../providers/transaction_provider.dart';
import '../providers/theme_provider.dart';
import '../utils/app_strings.dart';
import '../screens/add_transaction_screen.dart';

class TransactionCard extends StatelessWidget {
  final TransactionModel transaction;
  const TransactionCard({super.key, required this.transaction});

  IconData _getIconForLabel(String label) {
    switch (label.toLowerCase()) {
      case 'food':
      case 'snacks':
        return Icons.restaurant;
      case 'outing':
        return Icons.directions_car;
      case 'shopping':
        return Icons.shopping_bag;
      case 'housing':
      case 'utilities':
        return Icons.house;
      case 'salary':
      case 'income':
        return Icons.currency_rupee;
      default:
        return Icons.receipt_long;
    }
  }

  Color _getColorForLabel(String label) {
    switch (label.toLowerCase()) {
      case 'food':
      case 'snacks':
        return Colors.orange;
      case 'outing':
        return Colors.blue;
      case 'shopping':
        return Colors.purple;
      case 'housing':
      case 'utilities':
        return Colors.teal;
      case 'salary':
      case 'income':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isIncome = transaction.isIncome;
    final sign = isIncome ? "+" : "-";
    final color = isIncome ? Colors.green[700] : Colors.red[700];

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 0,
      color: Theme.of(context).cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding: const EdgeInsets.only(left: 16, right: 8, top: 8, bottom: 8),
        leading: CircleAvatar(
          backgroundColor: _getColorForLabel(transaction.label).withOpacity(0.2),
          child: Icon(
            _getIconForLabel(transaction.label),
            color: _getColorForLabel(transaction.label),
          ),
        ),
        title: Text(
          AppStrings.get(Provider.of<ThemeProvider>(context).language, transaction.label),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              DateFormat.yMMMd().add_jm().format(transaction.date),
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
            if (transaction.description != null && transaction.description!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 2.0),
                child: Text(
                  transaction.description!,
                  style: TextStyle(color: Colors.grey[800], fontSize: 13),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$sign ₹ ${transaction.amount.toStringAsFixed(2)}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: color,
              ),
            ),
            PopupMenuButton<TransactionMenuAction>(
              icon: const Icon(Icons.more_vert, color: Colors.grey),
              onSelected: (value) {
                if (value == TransactionMenuAction.edit) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => AddTransactionScreen(transactionToEdit: transaction)),
                  );
                } else if (value == TransactionMenuAction.delete) {
                  if (transaction.id != null) {
                    Provider.of<TransactionProvider>(context, listen: false)
                        .deleteTransaction(transaction.id!);
                  }
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: TransactionMenuAction.edit,
                  child: Row(
                    children: [
                      Icon(Icons.edit, size: 18, color: Colors.blue),
                      SizedBox(width: 8),
                      Text(AppStrings.get(Provider.of<ThemeProvider>(context).language, 'edit')),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: TransactionMenuAction.delete,
                  child: Row(
                    children: [
                      Icon(Icons.delete, size: 18, color: Colors.red),
                      SizedBox(width: 8),
                      Text(AppStrings.get(Provider.of<ThemeProvider>(context).language, 'delete')),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

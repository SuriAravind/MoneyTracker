import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../models/transaction_model.dart';
import '../providers/transaction_provider.dart';
import '../providers/theme_provider.dart';
import '../utils/app_strings.dart';
import 'package:intl/intl.dart';

class AddTransactionScreen extends StatefulWidget {
  final TransactionModel? transactionToEdit;
  const AddTransactionScreen({super.key, this.transactionToEdit});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _amountController = TextEditingController();
  final _descriptionController = TextEditingController();
  bool _isIncome = false;
  DateTime _selectedDate = DateTime.now();
  String _selectedLabel = 'Food';

  final List<String> _expenseLabels = ['Food', 'Snacks', 'Outing', 'Shopping', 'Transport', 'Utilities', 'Housing', 'Other'];
  final List<String> _incomeLabels = ['Salary', 'Freelance', 'Investment', 'Other'];

  @override
  void initState() {
    super.initState();
    if (widget.transactionToEdit != null) {
      _amountController.text = widget.transactionToEdit!.amount.toString();
      _isIncome = widget.transactionToEdit!.isIncome;
      _selectedDate = widget.transactionToEdit!.date;
      _selectedLabel = widget.transactionToEdit!.label;
      if (widget.transactionToEdit!.description != null) {
        _descriptionController.text = widget.transactionToEdit!.description!;
      }
    }
  }

  void _saveTransaction() {
    if (_amountController.text.isEmpty) return;

    final amount = double.tryParse(_amountController.text.replaceAll(',', '.'));
    if (amount == null || amount <= 0) return;

    final newTx = TransactionModel(
      id: widget.transactionToEdit?.id,
      amount: amount,
      isIncome: _isIncome,
      label: _selectedLabel,
      date: _selectedDate,
      description: _descriptionController.text.trim().isEmpty ? null : _descriptionController.text.trim(),
    );

    if (widget.transactionToEdit == null) {
      Provider.of<TransactionProvider>(context, listen: false).addTransaction(newTx);
    } else {
      Provider.of<TransactionProvider>(context, listen: false).updateTransaction(newTx);
    }
    Navigator.pop(context);
  }

  void _presentDatePicker() {
    showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    ).then((pickedDate) {
      if (pickedDate == null) return;
      setState(() {
        _selectedDate = pickedDate;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final labels = _isIncome ? _incomeLabels : _expenseLabels;
    if (!labels.contains(_selectedLabel)) {
      _selectedLabel = labels.first;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.transactionToEdit == null ? AppStrings.get(Provider.of<ThemeProvider>(context).language, 'add_transaction') : AppStrings.get(Provider.of<ThemeProvider>(context).language, 'edit_transaction')),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Toggle Switch
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(AppStrings.get(Provider.of<ThemeProvider>(context).language, 'Expense'), style: TextStyle(fontWeight: FontWeight.bold)),
                Switch(
                  value: _isIncome,
                  activeColor: Colors.green,
                  inactiveTrackColor: Colors.red[200],
                  inactiveThumbColor: Colors.red,
                  onChanged: (val) {
                    setState(() {
                      _isIncome = val;
                      _selectedLabel = (_isIncome ? _incomeLabels : _expenseLabels).first;
                    });
                  },
                ),
                Text(AppStrings.get(Provider.of<ThemeProvider>(context).language, 'Income'), style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 20),
            
            // Amount Input
            TextField(
              controller: _amountController,
              decoration: InputDecoration(
                labelText: AppStrings.get(Provider.of<ThemeProvider>(context).language, 'amount'),
                prefixIcon: const Icon(Icons.currency_rupee),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
              ),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
              ],
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // Description Input
            TextField(
              controller: _descriptionController,
              maxLength: 500,
              decoration: InputDecoration(
                labelText: AppStrings.get(Provider.of<ThemeProvider>(context).language, 'description'),
                prefixIcon: const Icon(Icons.notes),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
              ),
              keyboardType: TextInputType.text,
            ),
            const SizedBox(height: 20),

            // Label Chip Selection
            Align(
              alignment: Alignment.centerLeft,
              child: Text(AppStrings.get(Provider.of<ThemeProvider>(context).language, 'category'), style: const TextStyle(fontWeight: FontWeight.bold))),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: labels.map((label) {
                return ChoiceChip(
                  label: Text(AppStrings.get(Provider.of<ThemeProvider>(context).language, label)),
                  selected: _selectedLabel == label,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _selectedLabel = label;
                      });
                    }
                  },
                  selectedColor: const Color(0xFF2E6FF2).withOpacity(0.2),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),

            // Date Picker
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Date: ${DateFormat.yMd().format(_selectedDate)}',
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                  TextButton(
                    onPressed: _presentDatePicker,
                    child: Text(AppStrings.get(Provider.of<ThemeProvider>(context).language, 'choose_date'), style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),

            // Save Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E6FF2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: _saveTransaction,
                child: const Text(
                  'Save Transaction',
                  style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

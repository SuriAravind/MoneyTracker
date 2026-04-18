import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/transaction_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/transaction_card.dart';
import '../models/transaction_model.dart';
import 'add_transaction_screen.dart';
import '../utils/app_strings.dart';
import 'settings_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _isTransactionGridView = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset('assets/app_logo.png', width: 32, height: 32, fit: BoxFit.cover),
            ),
            const SizedBox(width: 12),
            const Text('Money Tracker', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
      body: Consumer<TransactionProvider>(
        builder: (context, provider, child) {
          return SingleChildScrollView(
            child: Column(
              children: [
                _buildFilterTabs(provider),
                const SizedBox(height: 10),
                _buildFilters(provider),
                const SizedBox(height: 10),
                _buildSummaryCards(provider),
                const SizedBox(height: 10),
                _buildDynamicChartSection(provider),
                const SizedBox(height: 20),
                _buildForecastSection(provider),
                const SizedBox(height: 20),
                _buildTransactionsList(provider),
              ],
            ),
          );
        },
      ),
      floatingActionButton: Consumer<TransactionProvider>(
        builder: (context, provider, child) {
          // Hide Add button unless Daily mode is selected
          if (provider.mode != FilterMode.daily) return const SizedBox.shrink();

          return FloatingActionButton(
            backgroundColor: const Color(0xFF2E6FF2),
            shape: const CircleBorder(),
            child: const Icon(Icons.add, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const AddTransactionScreen(),
                ),
              );
            },
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(icon: const Icon(Icons.home, color: Color(0xFF2E6FF2)), onPressed: () {}),
            const SizedBox(width: 48), // Space for FAB
            IconButton(
              icon: const Icon(Icons.person),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SettingsScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterTabs(TransactionProvider provider) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: FilterMode.values.map((mode) {
        final isSelected = provider.mode == mode;
        return GestureDetector(
          onTap: () => provider.setMode(mode),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: isSelected ? Theme.of(context).cardColor : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Theme.of(context).dividerColor.withOpacity(0.20)),
              boxShadow: isSelected
                  ? [BoxShadow(color: Theme.of(context).shadowColor.withOpacity(0.20), blurRadius: 4)]
                  : [],
            ),
            child: Text(
              AppStrings.get(Provider.of<ThemeProvider>(context).language, mode.name),
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? const Color(0xFF2E6FF2) : Colors.grey,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildFilters(TransactionProvider provider) {
    if (provider.availableCategories.length <= 1) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          Expanded(
            child: DropdownButtonHideUnderline(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Theme.of(context).dividerColor.withOpacity(0.20)),
                  boxShadow: [BoxShadow(color: Theme.of(context).shadowColor.withOpacity(0.02), blurRadius: 4)],
                ),
                child: DropdownButton<String>(
                  value: provider.categoryFilter,
                  isExpanded: true,
                  icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF2E6FF2)),
                  onChanged: (String? newValue) {
                    if (newValue != null) provider.setCategoryFilter(newValue);
                  },
                  items: provider.availableCategories.map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(
                        value == 'All' ? 'All Categories' : value,
                        style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).textTheme.bodyLarge?.color),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
          if (provider.mode == FilterMode.monthly) ...[
            const SizedBox(width: 8),
            DropdownButtonHideUnderline(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Theme.of(context).dividerColor.withOpacity(0.20)),
                  boxShadow: [BoxShadow(color: Theme.of(context).shadowColor.withOpacity(0.02), blurRadius: 4)],
                ),
                child: DropdownButton<String>(
                  value: provider.selectedYear,
                  icon: const Padding(
                    padding: EdgeInsets.only(left: 8.0),
                    child: Icon(Icons.date_range, color: Color(0xFF2E6FF2)),
                  ),
                  onChanged: (String? newValue) {
                    if (newValue != null) provider.setSelectedYear(newValue);
                  },
                  items: provider.availableYears.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(
                        value,
                        style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).textTheme.bodyLarge?.color),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _showEditLimitDialog(BuildContext context, TransactionProvider provider, String cat, double currentLimit) {
    final TextEditingController limitController = TextEditingController(text: currentLimit.toStringAsFixed(0));
    showDialog(
      context: context,
      builder: (ctx) {
         return AlertDialog(
           title: Text("${AppStrings.get(Provider.of<ThemeProvider>(context, listen: false).language, 'set_limit_for')} ${AppStrings.get(Provider.of<ThemeProvider>(context, listen: false).language, cat)}"),
           content: TextField(
             controller: limitController,
             keyboardType: const TextInputType.numberWithOptions(decimal: true),
             decoration: InputDecoration(labelText: AppStrings.get(Provider.of<ThemeProvider>(context, listen: false).language, 'limit_amount'), prefixIcon: Icon(Icons.currency_rupee)),
           ),
           actions: [
             TextButton(onPressed: () => Navigator.pop(ctx), child: Text(AppStrings.get(Provider.of<ThemeProvider>(context, listen: false).language, 'cancel'))),
             ElevatedButton(onPressed: () {
               final newLimit = double.tryParse(limitController.text);
               if (newLimit != null && newLimit > 0) {
                 provider.setCategoryLimit(cat, newLimit);
                 Navigator.pop(ctx);
               }
             }, child: Text(AppStrings.get(Provider.of<ThemeProvider>(context, listen: false).language, 'save'))),
           ]
         );
      }
    );
  }

  bool _isTransactionInPeriod(DateTime txDate, FilterMode mode, String selectedYear) {
    final now = DateTime.now();
    if (mode == FilterMode.daily) {
      return txDate.year == now.year && txDate.month == now.month;
    } else if (mode == FilterMode.monthly) {
      return txDate.year.toString() == selectedYear;
    } else {
      return true;
    }
  }

  double _getBudgetMultiplier(FilterMode mode) {
    if (mode == FilterMode.monthly) return 12.0;
    return 1.0;
  }

  Widget _buildForecastSection(TransactionProvider provider) {
    if (provider.mode != FilterMode.daily) return const SizedBox.shrink();

    final categories = provider.availableCategories.where((c) => c != 'All').toList();

    // Mathematically lock the width constraint natively exactly matching 2-cards per viewport
    double screenWidth = MediaQuery.of(context).size.width;
    double cardWidth = (screenWidth - 32 - 12) / 2.0;

    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Consumer<ThemeProvider>(
             builder: (ctx, theme, _) => Text(
               AppStrings.get(theme.language, 'budget_forecast'), 
               style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)
             ),
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            children: categories.map((cat) {
                final spent = provider.transactions
                    .where((tx) => tx.label == cat && !tx.isIncome && _isTransactionInPeriod(tx.date, provider.mode, provider.selectedYear))
                    .fold(0.0, (s, tx) => s + tx.amount);

                final baseBudget = provider.categoryLimits[cat] ?? 5000.0;
                final budget = baseBudget * _getBudgetMultiplier(provider.mode);
                
                final percent = spent / budget;
                final isOverBudget = percent >= 1.0;
                final isHighRisk = percent > 0.8 && !isOverBudget;
                
                Color gaugeColor = Colors.green;
                if (isOverBudget) {
                  gaugeColor = Colors.red;
                } else if (isHighRisk) {
                  gaugeColor = Colors.orange;
                }

                final isCurrentMonth = provider.mode == FilterMode.daily; 

                return Container(
                  width: cardWidth,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Theme.of(context).dividerColor.withOpacity(0.20)),
                    boxShadow: [BoxShadow(color: Theme.of(context).shadowColor.withOpacity(0.02), blurRadius: 4)],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Flexible(
                                child: Text(AppStrings.get(Provider.of<ThemeProvider>(context).language, cat), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16), overflow: TextOverflow.ellipsis),
                              ),
                              if (isCurrentMonth) ...[
                                const SizedBox(width: 4),
                                IconButton(
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                  icon: const Icon(Icons.edit, size: 14),
                                  color: Theme.of(context).textTheme.bodyMedium?.color,
                                  onPressed: () => _showEditLimitDialog(context, provider, cat, baseBudget),
                                )
                              ]
                            ]
                          ),
                        ),
                        if (!isCurrentMonth)
                          Text("₹ ${spent.toStringAsFixed(0)}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                      ],
                    ),
                    if (isCurrentMonth) ...[
                      const SizedBox(height: 12),
                      LinearProgressIndicator(
                        value: percent.clamp(0.0, 1.0),
                        color: gaugeColor,
                        minHeight: 8,
                        borderRadius: BorderRadius.circular(4),
                        backgroundColor: gaugeColor.withOpacity(0.1),
                      ),
                      const SizedBox(height: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "₹ ${spent.toStringAsFixed(0)} / ₹ ${budget.toStringAsFixed(0)}", 
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.grey)
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Icon(isOverBudget ? Icons.warning : Icons.info_outline, color: gaugeColor, size: 14),
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                   isOverBudget ? AppStrings.get(Provider.of<ThemeProvider>(context).language, 'limit_exceeded') : (isHighRisk ? AppStrings.get(Provider.of<ThemeProvider>(context).language, 'high_burn_rate') : AppStrings.get(Provider.of<ThemeProvider>(context).language, 'on_track')),
                                   style: TextStyle(color: gaugeColor, fontSize: 11, fontWeight: FontWeight.bold),
                                   overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ]
                      )
                    ] else ...[
                       const SizedBox(height: 12),
                       Text(AppStrings.get(Provider.of<ThemeProvider>(context).language, 'total_accumulated_timeline'), style: TextStyle(color: Theme.of(context).hintColor, fontSize: 11))
                    ]
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
      ),
    );
  }

  Widget _buildSummaryCards(TransactionProvider provider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: _SummaryCard(
              title: AppStrings.get(Provider.of<ThemeProvider>(context).language, 'total_income'),
              amount: "+ ₹ ${provider.totalIncome.toStringAsFixed(2)}",
              color: Colors.green,
              icon: Icons.arrow_downward,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _SummaryCard(
              title: AppStrings.get(Provider.of<ThemeProvider>(context).language, 'total_expenses'),
              amount: "- ₹ ${provider.totalExpense.toStringAsFixed(2)}",
              color: Colors.red,
              icon: Icons.arrow_upward,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDynamicChartSection(TransactionProvider provider) {
    final Map<String, double> totals = {};

    if (provider.mode == FilterMode.daily) {
      final expenses = provider.transactions.where((tx) => !tx.isIncome);
      if (expenses.isEmpty) return const SizedBox.shrink();
      for (var tx in expenses) {
        totals[tx.label] = (totals[tx.label] ?? 0.0) + tx.amount;
      }
    } else if (provider.mode == FilterMode.monthly) {
      if (provider.monthlySummaries.isEmpty) return const SizedBox.shrink();
      for (var s in provider.monthlySummaries) {
        if (s.expense > 0) totals[s.title] = s.expense;
      }
    } else if (provider.mode == FilterMode.yearly) {
      if (provider.yearlySummaries.isEmpty) return const SizedBox.shrink();
      for (var s in provider.yearlySummaries) {
        if (s.expense > 0) totals[s.title] = s.expense;
      }
    }

    if (totals.isEmpty) return const SizedBox.shrink();

    final List<PieChartSectionData> sections = [];
    final List<Widget> legendItems = [];
    final colors = [Colors.blue, Colors.orange, Colors.purple, Colors.teal, Colors.red, Colors.green];
    int colorIndex = 0;

    final double totalAmount = totals.values.fold(0.0, (sum, val) => sum + val);

    totals.forEach((label, amount) {
      final color = colors[colorIndex % colors.length];
      sections.add(PieChartSectionData(
        value: amount,
        title: '',
        radius: 40,
        color: color,
      ));
      
      final percentage = totalAmount > 0 ? (amount / totalAmount) * 100 : 0;
      final displayLabel = "$label ${percentage.toStringAsFixed(1)}%";

      legendItems.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 6.0),
          child: Row(
            children: [
              Container(width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
              const SizedBox(width: 8),
              Expanded(child: Text(displayLabel, style: const TextStyle(fontSize: 12), overflow: TextOverflow.ellipsis)),
            ],
          ),
        ),
      );
      colorIndex++;
    });

    return Container(
      height: 200,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Theme.of(context).dividerColor.withOpacity(0.20)),
        boxShadow: [BoxShadow(color: Theme.of(context).shadowColor.withOpacity(0.02), blurRadius: 4)],
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: PieChart(
              PieChartData(
                sections: sections,
                centerSpaceRadius: 40,
                sectionsSpace: 2,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 2,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: legendItems,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionsList(TransactionProvider provider) {
    String title = AppStrings.get(Provider.of<ThemeProvider>(context).language, 'recent_transactions');
    Widget contentWidget;

    if (provider.mode == FilterMode.daily) {
      if (provider.transactions.isEmpty) {
        contentWidget = Center(child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(AppStrings.get(Provider.of<ThemeProvider>(context).language, 'no_transactions_yet')),
        ));
      } else {
        if (_isTransactionGridView) {
          contentWidget = Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                mainAxisExtent: 70,
              ),
              itemCount: provider.transactions.length,
              itemBuilder: (context, index) {
                return _TransactionGridCard(transaction: provider.transactions[index]);
              },
            ),
          );
        } else {
          contentWidget = ListView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            children: provider.transactions.map((tx) => TransactionCard(transaction: tx)).toList(),
          );
        }
      }
    } else {
      final isMonthly = provider.mode == FilterMode.monthly;
      final summaries = isMonthly ? provider.monthlySummaries : provider.yearlySummaries;
      title = isMonthly ? AppStrings.get(Provider.of<ThemeProvider>(context).language, 'monthly_accumulation') : AppStrings.get(Provider.of<ThemeProvider>(context).language, 'yearly_accumulation');

      if (summaries.isEmpty) {
        contentWidget = Center(child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(AppStrings.get(Provider.of<ThemeProvider>(context).language, 'no_data')),
        ));
      } else {
        contentWidget = Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              mainAxisExtent: 60,
            ),
            itemCount: summaries.length,
            itemBuilder: (context, index) {
              return _PeriodSummaryGridCard(summary: summaries[index]);
            },
          ),
        );
      }
    }

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                 Text(
                   title,
                   style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                 ),
                 if (provider.mode == FilterMode.daily)
                   IconButton(
                     icon: Icon(_isTransactionGridView ? Icons.view_list : Icons.grid_view),
                     onPressed: () {
                       setState(() {
                         _isTransactionGridView = !_isTransactionGridView;
                       });
                     },
                   )
              ]
            )
          ),
          contentWidget,
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String amount;
  final Color color;
  final IconData icon;

  const _SummaryCard({
    required this.title,
    required this.amount,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor.withOpacity(0.20)),
        boxShadow: [BoxShadow(color: Theme.of(context).shadowColor.withOpacity(0.02), blurRadius: 4)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 12,
                backgroundColor: color.withOpacity(0.2),
                child: Icon(icon, size: 14, color: color),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            amount,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _PeriodSummaryGridCard extends StatelessWidget {
  final PeriodSummary summary;
  const _PeriodSummaryGridCard({required this.summary});

  @override
  Widget build(BuildContext context) {
    final balanceColor = summary.balance >= 0 ? Colors.green[700] : Colors.red[700];
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).dividerColor.withOpacity(0.20)),
      ),
      padding: const EdgeInsets.all(2.0),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              summary.title,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Theme.of(context).textTheme.bodyLarge?.color),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              "${summary.balance >= 0 ? '+' : '-'} ₹ ${summary.balance.abs().toStringAsFixed(0)}",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: balanceColor),
            ),
          ],
        ),
      ),
    );
  }
}

class _TransactionGridCard extends StatelessWidget {
  final TransactionModel transaction;
  const _TransactionGridCard({required this.transaction});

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
    final color = isIncome ? Colors.green[700] : Colors.red[700];
    final sign = isIncome ? "+" : "-";

    final catIcon = _getIconForLabel(transaction.label);
    final catColor = _getColorForLabel(transaction.label);

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).dividerColor.withOpacity(0.20)),
      ),
      padding: const EdgeInsets.only(left: 8.0, top: 4.0, bottom: 4.0, right: 0.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: catColor.withOpacity(0.15),
                  child: Icon(catIcon, color: catColor, size: 16),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(AppStrings.get(Provider.of<ThemeProvider>(context).language, transaction.label), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13), overflow: TextOverflow.ellipsis),
                      if (transaction.description != null && transaction.description!.isNotEmpty)
                         Text(transaction.description!, style: const TextStyle(fontSize: 10, color: Colors.grey), maxLines: 1, overflow: TextOverflow.ellipsis),
                      Text("$sign ₹ ${transaction.amount.toStringAsFixed(0)}", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: color), overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
              ],
            ),
          ),
          PopupMenuButton<TransactionMenuAction>(
            icon: const Icon(Icons.more_vert, color: Colors.grey, size: 18),
            splashRadius: 20,
            padding: EdgeInsets.zero,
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
                child: Text(AppStrings.get(Provider.of<ThemeProvider>(context).language, 'edit'), style: const TextStyle(fontSize: 13)),
              ),
              PopupMenuItem(
                value: TransactionMenuAction.delete,
                child: Text(AppStrings.get(Provider.of<ThemeProvider>(context).language, 'delete'), style: const TextStyle(fontSize: 13, color: Colors.red)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

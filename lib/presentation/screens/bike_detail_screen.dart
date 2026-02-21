import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/bike.dart';
import '../providers/bike_provider.dart';
import '../providers/expense_provider.dart';

class BikeDetailScreen extends ConsumerStatefulWidget {
  final Bike bike;
  const BikeDetailScreen({super.key, required this.bike});

  @override
  ConsumerState<BikeDetailScreen> createState() => _BikeDetailScreenState();
}

class _BikeDetailScreenState extends ConsumerState<BikeDetailScreen> {
  double _totalInvestment = 0.0;
  bool _isLoadingInvestment = true;

  @override
  void initState() {
    super.initState();
    _loadInvestment();
  }

  Future<void> _loadInvestment() async {
    final investment = await ref.read(bikesProvider.notifier).getInvestment(widget.bike.id!, widget.bike.purchasePrice);
    if (mounted) {
      setState(() {
        _totalInvestment = investment;
        _isLoadingInvestment = false;
      });
    }
  }

  void _showAddExpenseDialog() {
    final typeCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final amountCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Expense'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: typeCtrl, decoration: const InputDecoration(labelText: 'Expense Type (e.g. Repair)')),
              TextField(controller: descCtrl, decoration: const InputDecoration(labelText: 'Description')),
              TextField(controller: amountCtrl, decoration: const InputDecoration(labelText: 'Amount'), keyboardType: TextInputType.number),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () async {
                if (typeCtrl.text.isEmpty || amountCtrl.text.isEmpty) return;
                await ref.read(expenseServiceProvider).addExpense(
                  widget.bike.id!,
                  typeCtrl.text,
                  descCtrl.text,
                  double.parse(amountCtrl.text),
                  DateTime.now(),
                );
                // Reload aggregate investment
                _loadInvestment();
                if (context.mounted) Navigator.pop(context);
              },
              child: const Text('Save Expense'),
            )
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final expensesState = ref.watch(expensesProvider(widget.bike.id!));

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.bike.brand} ${widget.bike.model} Details'),
      ),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left: Bike Details
          Expanded(
            flex: 1,
            child: Card(
              margin: const EdgeInsets.all(16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Bike Information', style: Theme.of(context).textTheme.headlineSmall),
                    const Divider(),
                    _infoRow('Reg No', widget.bike.registrationNo),
                    _infoRow('Year', widget.bike.year.toString()),
                    _infoRow('Color', widget.bike.color ?? 'N/A'),
                    _infoRow('Engine No', widget.bike.engineNo ?? 'N/A'),
                    _infoRow('Chassis No', widget.bike.chassisNo ?? 'N/A'),
                    _infoRow('Status', widget.bike.status),
                    _infoRow('Purchase Price', 'TK ${widget.bike.purchasePrice.toStringAsFixed(2)}'),
                    const SizedBox(height: 16),
                    Text('Total Investment', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.blueAccent)),
                    _isLoadingInvestment
                        ? const CircularProgressIndicator()
                        : Text('TK ${_totalInvestment.toStringAsFixed(2)}', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
          ),
          // Right: Expenses List
          Expanded(
            flex: 1,
            child: Card(
              margin: const EdgeInsets.all(16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Expenses', style: Theme.of(context).textTheme.headlineSmall),
                        ElevatedButton.icon(
                          onPressed: _showAddExpenseDialog,
                          icon: const Icon(Icons.add),
                          label: const Text('Add Expense'),
                        )
                      ],
                    ),
                    const Divider(),
                    Expanded(
                      child: expensesState.when(
                        data: (expenses) {
                          if (expenses.isEmpty) return const Center(child: Text('No expenses recorded.'));
                          return ListView.builder(
                            itemCount: expenses.length,
                            itemBuilder: (context, index) {
                              final ex = expenses[index];
                              return ListTile(
                                title: Text(ex.expenseType),
                                subtitle: Text(ex.description ?? ''),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text('TK ${ex.amount.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
                                    IconButton(
                                      icon: const Icon(Icons.delete, color: Colors.red),
                                      onPressed: () async {
                                        await ref.read(expenseServiceProvider).deleteExpense(ex.id!, widget.bike.id!);
                                        _loadInvestment();
                                      },
                                    )
                                  ],
                                ),
                              );
                            },
                          );
                        },
                        loading: () => const Center(child: CircularProgressIndicator()),
                        error: (e, st) => Center(child: Text('Error: $e')),
                      ),
                    )
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(value),
        ],
      ),
    );
  }
}

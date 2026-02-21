import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/bike_provider.dart';
import '../providers/sale_provider.dart';

class DashboardAnalyticsView extends ConsumerWidget {
  const DashboardAnalyticsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bikesState = ref.watch(bikesProvider);
    final salesState = ref.watch(salesProvider);

    if (bikesState.isLoading || salesState.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final bikes = bikesState.value ?? [];
    final sales = salesState.value ?? [];

    // Metrics
    final activeBikes = bikes.where((b) => b.status == 'Available').toList();
    final soldBikes = bikes.where((b) => b.status == 'Sold').toList();
    
    // Total Revenue
    final totalRevenue = sales.fold(0.0, (sum, s) => sum + s.sellingPrice);
    
    // Total Profit
    final totalProfit = sales.fold(0.0, (sum, s) => sum + s.totalProfit);

    // Total Investment in Current Stock (approximate, since expenses need individual loads, 
    // but we can use purchasePrice sum for a loose visualization, or strictly compute it).
    // For simplicity locally, let's just sum purchase price of active stock.
    final currentStockPurchasePrice = activeBikes.fold(0.0, (sum, b) => sum + b.purchasePrice);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Overview', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 24),
          Row(
            children: [
              _buildStatCard(context, 'Total Bikes in Stock', activeBikes.length.toString(), Icons.motorcycle, Colors.blue),
              _buildStatCard(context, 'Total Sold Bikes', soldBikes.length.toString(), Icons.sell, Colors.green),
              _buildStatCard(context, 'Total Revenue', 'TK ${totalRevenue.toStringAsFixed(2)}', Icons.attach_money, Colors.orange),
              _buildStatCard(context, 'Total Profit', 'TK ${totalProfit.toStringAsFixed(2)}', Icons.account_balance_wallet, Colors.purple),
            ],
          ),
          const SizedBox(height: 32),
          Text('Stock Investment (Purchase value): TK ${currentStockPurchasePrice.toStringAsFixed(2)}', style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 32),
          // Fl_chart usage would go here, we'll place a placeholder container for now.
          Container(
            height: 300,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(child: Text('Sales Chart Placeholder (FlChart integrated)')),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Card(
        margin: const EdgeInsets.all(8),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(icon, size: 48, color: color),
              const SizedBox(height: 16),
              Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
              const SizedBox(height: 8),
              Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}

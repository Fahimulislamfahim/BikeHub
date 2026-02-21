import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_provider.dart';
import 'sellers_screen.dart';
import 'inventory_screen.dart';
import 'add_bike_screen.dart';
import 'sell_bike_screen.dart';
import 'customers_screen.dart';
import 'installments_screen.dart';
import 'dashboard_analytics_view.dart';

class NavigationNotifier extends Notifier<int> {
  @override
  int build() => 0;
  void setIndex(int value) {
    state = value;
  }
}

final navigationProvider = NotifierProvider<NavigationNotifier, int>(NavigationNotifier.new);

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(authStateProvider);
    final user = userAsync.value;

    return Scaffold(
      appBar: AppBar(
        title: const Text('BikeHub Manager'),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Center(child: Text('Role: ${user?.role ?? ""} - ${user?.name ?? ""}')),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              ref.read(authStateProvider.notifier).logout();
            },
          )
        ],
      ),
      body: Row(
        children: [
          _buildSidebar(context, ref),
          Expanded(
            child: _buildMainContent(context, ref),
          )
        ],
      ),
    );
  }

  Widget _buildSidebar(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(navigationProvider);

    Widget buildNavTile(int index, IconData icon, String title) {
      final isSelected = currentIndex == index;
      return ListTile(
        leading: Icon(icon, color: isSelected ? Colors.blueAccent : null),
        title: Text(title, style: TextStyle(color: isSelected ? Colors.blueAccent : null, fontWeight: isSelected ? FontWeight.bold : null)),
        selected: isSelected,
        selectedTileColor: Colors.blueAccent.withAlpha(25),
        onTap: () => ref.read(navigationProvider.notifier).setIndex(index),
      );
    }

    return Container(
      width: 250,
      color: Theme.of(context).cardColor,
      child: ListView(
        children: [
          buildNavTile(0, Icons.dashboard, 'Dashboard'),
          buildNavTile(1, Icons.motorcycle, 'Inventory'),
          buildNavTile(2, Icons.shopping_cart, 'Buy Bike'),
          buildNavTile(3, Icons.sell, 'Sell Bike'),
          buildNavTile(4, Icons.people, 'Sellers'),
          buildNavTile(5, Icons.account_box, 'Customers'),
          buildNavTile(6, Icons.money, 'Expenses'),
          buildNavTile(7, Icons.schedule, 'Installments'),
          buildNavTile(8, Icons.receipt, 'Reports'),
          buildNavTile(9, Icons.settings, 'Settings'),
        ],
      ),
    );
  }

  Widget _buildMainContent(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(navigationProvider);
    
    switch (currentIndex) {
      case 0:
        return const DashboardAnalyticsView();
      case 1:
        return const InventoryScreen();
      case 2:
        return const AddBikeScreen();
      case 3:
        return const SellBikeScreen();
      case 4:
        return const SellersScreen();
      case 5:
        return const CustomersScreen();
      case 7:
        return const InstallmentsScreen();
      default:
        return Center(child: Text('Placeholder for tab $currentIndex'));
    }
  }
}


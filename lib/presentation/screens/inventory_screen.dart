import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/bike_provider.dart';
import 'add_bike_screen.dart';
import 'bike_detail_screen.dart';

class InventoryScreen extends ConsumerWidget {
  const InventoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bikesState = ref.watch(bikesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventory'),
      ),
      body: bikesState.when(
        data: (bikes) {
          if (bikes.isEmpty) {
            return const Center(child: Text('No bikes in inventory.'));
          }
          return ListView.builder(
            itemCount: bikes.length,
            itemBuilder: (context, index) {
              final bike = bikes[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: const Icon(Icons.motorcycle, size: 40),
                  title: Text('${bike.brand} ${bike.model} (${bike.year})'),
                  subtitle: Text('Reg: ${bike.registrationNo} | Status: ${bike.status}'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BikeDetailScreen(bike: bike),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Error: $e')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddBikeScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

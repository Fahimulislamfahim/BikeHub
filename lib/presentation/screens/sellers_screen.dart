import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/seller.dart';
import '../providers/seller_provider.dart';

class SellersScreen extends ConsumerStatefulWidget {
  const SellersScreen({super.key});

  @override
  ConsumerState<SellersScreen> createState() => _SellersScreenState();
}

class _SellersScreenState extends ConsumerState<SellersScreen> {
  void _showAddEditDialog([Seller? seller]) {
    final nameCtrl = TextEditingController(text: seller?.name);
    final phoneCtrl = TextEditingController(text: seller?.phone);
    final addrCtrl = TextEditingController(text: seller?.address);
    final nidCtrl = TextEditingController(text: seller?.nid);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(seller == null ? 'Add Seller' : 'Edit Seller'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Name')),
                TextField(controller: phoneCtrl, decoration: const InputDecoration(labelText: 'Phone')),
                TextField(controller: addrCtrl, decoration: const InputDecoration(labelText: 'Address')),
                TextField(controller: nidCtrl, decoration: const InputDecoration(labelText: 'NID')),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                if (nameCtrl.text.isEmpty || phoneCtrl.text.isEmpty) return;
                
                if (seller == null) {
                  ref.read(sellersProvider.notifier).addSeller(
                    nameCtrl.text,
                    phoneCtrl.text,
                    addrCtrl.text,
                    nidCtrl.text,
                  );
                } else {
                  final updated = Seller(
                    id: seller.id,
                    name: nameCtrl.text,
                    phone: phoneCtrl.text,
                    address: addrCtrl.text,
                    nid: nidCtrl.text,
                    createdAt: seller.createdAt,
                  );
                  ref.read(sellersProvider.notifier).updateSeller(updated);
                }
                Navigator.pop(context);
              },
              child: const Text('Save'),
            )
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final sellersState = ref.watch(sellersProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Sellers'),
      ),
      body: sellersState.when(
        data: (sellers) {
          if (sellers.isEmpty) {
            return const Center(child: Text('No sellers found. Add one!'));
          }
          return ListView.builder(
            itemCount: sellers.length,
            itemBuilder: (context, index) {
              final seller = sellers[index];
              return ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text(seller.name),
                subtitle: Text('Phone: ${seller.phone} | NID: ${seller.nid ?? "N/A"}'),
                trailing: IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => _showAddEditDialog(seller),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Error: $e')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddEditDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
}

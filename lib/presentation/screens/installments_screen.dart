import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/sale_provider.dart';
import '../providers/installment_provider.dart';
import '../providers/customer_provider.dart';

class InstallmentsScreen extends ConsumerWidget {
  const InstallmentsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final salesState = ref.watch(salesProvider);
    final customersState = ref.watch(customersProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Installment Management')),
      body: salesState.when(
        data: (sales) {
          final installmentSales = sales.where((s) => s.paymentType == 'Installment').toList();
          if (installmentSales.isEmpty) return const Center(child: Text('No installment sales found.'));

          return ListView.builder(
            itemCount: installmentSales.length,
            itemBuilder: (context, index) {
              final sale = installmentSales[index];
              final customer = customersState.value?.firstWhere((c) => c.id == sale.customerId, orElse: () => throw Exception('Customer missing'));
              
              return ExpansionTile(
                title: Text('Sale #${sale.id} - ${customer?.name ?? 'Unknown Customer'}'),
                subtitle: Text('Total Price: TK ${sale.sellingPrice.toStringAsFixed(2)}'),
                children: [
                  _InstallmentsListWidget(saleId: sale.id!),
                ],
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Error: $e')),
      ),
    );
  }
}

class _InstallmentsListWidget extends ConsumerWidget {
  final int saleId;
  const _InstallmentsListWidget({required this.saleId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final installmentsState = ref.watch(installmentsForSaleProvider(saleId));

    return installmentsState.when(
      data: (installments) {
        if (installments.isEmpty) return const Padding(padding: EdgeInsets.all(16), child: Text('No installments scheduled.'));
        
        return Column(
          children: installments.map((inst) {
            final isOverdue = inst.paidStatus == 'Unpaid' && inst.dueDate.isBefore(DateTime.now());
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: inst.paidStatus == 'Paid' ? Colors.green : (isOverdue ? Colors.red : Colors.orange),
                child: Icon(inst.paidStatus == 'Paid' ? Icons.check : Icons.schedule, color: Colors.white),
              ),
              title: Text('Installment ${inst.installmentNo} - TK ${inst.amount.toStringAsFixed(2)}'),
              subtitle: Text('Due: ${inst.dueDate.toLocal().toString().split(' ')[0]}'),
              trailing: inst.paidStatus == 'Unpaid' 
                ? ElevatedButton(
                    onPressed: () => ref.read(installmentServiceProvider).markAsPaid(inst.id!, saleId),
                    child: const Text('Mark Paid'),
                  )
                : const Text('PAID', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
            );
          }).toList(),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, st) => Text('Error: $e'),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/customer_provider.dart';
import '../providers/bike_provider.dart';
import '../providers/sale_provider.dart';
import '../../domain/entities/bike.dart';
import '../../domain/entities/customer.dart';

class SellBikeScreen extends ConsumerStatefulWidget {
  const SellBikeScreen({super.key});

  @override
  ConsumerState<SellBikeScreen> createState() => _SellBikeScreenState();
}

class _SellBikeScreenState extends ConsumerState<SellBikeScreen> {
  Bike? _selectedBike;
  Customer? _selectedCustomer;
  
  final _priceCtrl = TextEditingController();
  final _advanceCtrl = TextEditingController();
  final _discountCtrl = TextEditingController();
  final _installmentsCtrl = TextEditingController();
  
  String _paymentType = 'Cash'; // 'Cash' or 'Installment'
  double _aggregateInvestment = 0.0;
  bool _isLoadingInvestment = false;

  void _onBikeSelected(Bike? bike) async {
    setState(() {
      _selectedBike = bike;
      _isLoadingInvestment = true;
    });
    
    if (bike != null) {
      final inv = await ref.read(bikesProvider.notifier).getInvestment(bike.id!, bike.purchasePrice);
      if (mounted) {
         setState(() {
            _aggregateInvestment = inv;
            _isLoadingInvestment = false;
         });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bikesState = ref.watch(bikesProvider);
    final customersState = ref.watch(customersProvider);

    final availableBikes = bikesState.value?.where((b) => b.status == 'Available').toList() ?? [];
    final customersList = customersState.value ?? [];

    return Scaffold(
      appBar: AppBar(title: const Text('Sell Bike')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DropdownButtonFormField<Bike>(
                  decoration: const InputDecoration(labelText: 'Select Bike To Sell'),
                  initialValue: _selectedBike,
                  items: availableBikes.map((b) {
                    return DropdownMenuItem(
                      value: b,
                      child: Text('${b.brand} ${b.model} (${b.registrationNo})'),
                    );
                  }).toList(),
                  onChanged: _onBikeSelected,
                ),
                if (_selectedBike != null) ...[
                  const SizedBox(height: 16),
                  _isLoadingInvestment
                    ? const CircularProgressIndicator()
                    : Text('Total Investment Built: TK ${_aggregateInvestment.toStringAsFixed(2)}', 
                           style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueAccent)),
                ],
                const SizedBox(height: 16),
                DropdownButtonFormField<Customer>(
                  decoration: const InputDecoration(labelText: 'Select Customer'),
                  initialValue: _selectedCustomer,
                  items: customersList.map((c) {
                    return DropdownMenuItem(
                      value: c,
                      child: Text('${c.name} (${c.phone})'),
                    );
                  }).toList(),
                  onChanged: (c) => setState(() => _selectedCustomer = c),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _priceCtrl,
                  decoration: const InputDecoration(labelText: 'Selling Price *'),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _discountCtrl,
                  decoration: const InputDecoration(labelText: 'Discount'),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(labelText: 'Payment Type'),
                  initialValue: _paymentType,
                  items: ['Cash', 'Installment'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => _paymentType = val);
                  },
                ),
                if (_paymentType == 'Installment') ...[
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _advanceCtrl,
                    decoration: const InputDecoration(labelText: 'Advance Paid'),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _installmentsCtrl,
                    decoration: const InputDecoration(labelText: 'No. of Months (Installment Plan) *'),
                    keyboardType: TextInputType.number,
                  ),
                ],
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (_selectedBike == null || _selectedCustomer == null || _priceCtrl.text.isEmpty) return;
                      // Formulate request
                      await ref.read(salesProvider.notifier).sellBike(
                        bikeId: _selectedBike!.id!,
                        purchasePrice: _selectedBike!.purchasePrice,
                        customerId: _selectedCustomer!.id!,
                        sellingPrice: double.parse(_priceCtrl.text),
                        paymentType: _paymentType,
                        advancePaid: double.tryParse(_advanceCtrl.text),
                        discount: double.tryParse(_discountCtrl.text),
                        installmentMonths: int.tryParse(_installmentsCtrl.text),
                      );
                      
                      // Optionally clear/show success message
                      if (context.mounted) {
                         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Sale Recorded!')));
                         // Nav could reset or go to Dashboard
                      }
                    },
                    child: const Text('Confirm Sale'),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

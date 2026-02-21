import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/customer.dart';
import '../../domain/usecases/customer_usecase.dart';
import '../../data/repositories/customer_repository.dart';

final customerUseCaseProvider = Provider<CustomerUseCase>((ref) {
  final repo = CustomerRepository();
  return CustomerUseCase(repo);
});

final customersProvider = AsyncNotifierProvider<CustomersNotifier, List<Customer>>(CustomersNotifier.new);

class CustomersNotifier extends AsyncNotifier<List<Customer>> {
  @override
  FutureOr<List<Customer>> build() async {
    return ref.read(customerUseCaseProvider).getCustomers();
  }

  Future<void> addCustomer(String name, String phone, String? address, String? nid) async {
    await ref.read(customerUseCaseProvider).addCustomer(name: name, phone: phone, address: address, nid: nid);
    ref.invalidateSelf();
  }
}

import '../../data/repositories/customer_repository.dart';
import '../entities/customer.dart';

class CustomerUseCase {
  final CustomerRepository repository;

  CustomerUseCase(this.repository);

  Future<List<Customer>> getCustomers() {
    return repository.getAllCustomers();
  }

  Future<void> addCustomer({
    required String name,
    required String phone,
    String? address,
    String? nid,
  }) async {
    final customer = Customer(
      name: name,
      phone: phone,
      address: address,
      nid: nid,
      createdAt: DateTime.now(),
    );
    await repository.insertCustomer(customer);
  }
}

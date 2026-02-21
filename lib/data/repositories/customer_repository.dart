import '../database/database_helper.dart';
import '../models/customer_model.dart';
import '../../domain/entities/customer.dart';

class CustomerRepository {
  final dbHelper = DatabaseHelper.instance;

  Future<int> insertCustomer(Customer customer) async {
    final db = await dbHelper.database;
    final model = CustomerModel(
      id: customer.id,
      name: customer.name,
      phone: customer.phone,
      address: customer.address,
      nid: customer.nid,
      createdAt: customer.createdAt,
    );
    return await db.insert('customers', model.toMap());
  }

  Future<List<Customer>> getAllCustomers() async {
    final db = await dbHelper.database;
    final results = await db.query('customers', orderBy: 'name ASC');
    return results.map((e) => CustomerModel.fromMap(e)).toList();
  }
}

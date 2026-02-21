import '../database/database_helper.dart';
import '../models/installment_model.dart';
import '../../domain/entities/installment.dart';

class InstallmentRepository {
  final dbHelper = DatabaseHelper.instance;

  // Insert a bulk list of installments when a sale is created
  Future<void> insertInstallments(List<Installment> installments) async {
    final db = await dbHelper.database;
    var batch = db.batch();
    for (var i in installments) {
      final model = InstallmentModel(
        id: i.id,
        saleId: i.saleId,
        installmentNo: i.installmentNo,
        dueDate: i.dueDate,
        amount: i.amount,
        paidStatus: i.paidStatus,
        paidDate: i.paidDate,
      );
      batch.insert('installments', model.toMap());
    }
    await batch.commit();
  }

  // Update a specific installment's paid status
  Future<int> updateInstallmentStatus(int id, String paidStatus, DateTime? paidDate) async {
    final db = await dbHelper.database;
    return await db.update(
      'installments',
      {
        'paid_status': paidStatus,
        'paid_date': paidDate?.toIso8601String(),
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<Installment>> getInstallmentsForSale(int saleId) async {
    final db = await dbHelper.database;
    final results = await db.query('installments', where: 'sale_id = ?', whereArgs: [saleId], orderBy: 'installment_no ASC');
    return results.map((e) => InstallmentModel.fromMap(e)).toList();
  }
}

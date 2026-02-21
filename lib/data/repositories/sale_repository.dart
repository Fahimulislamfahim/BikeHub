import '../database/database_helper.dart';
import '../models/sale_model.dart';
import '../../domain/entities/sale.dart';

class SaleRepository {
  final dbHelper = DatabaseHelper.instance;

  Future<int> insertSale(Sale sale) async {
    final db = await dbHelper.database;
    final model = SaleModel(
      id: sale.id,
      bikeId: sale.bikeId,
      customerId: sale.customerId,
      sellingPrice: sale.sellingPrice,
      totalInvestmentSnapshot: sale.totalInvestmentSnapshot,
      totalProfit: sale.totalProfit,
      paymentType: sale.paymentType,
      advancePaid: sale.advancePaid,
      discount: sale.discount,
      saleDate: sale.saleDate,
      createdBy: sale.createdBy,
    );
    return await db.insert('sales', model.toMap());
  }

  Future<List<Sale>> getAllSales() async {
    final db = await dbHelper.database;
    final results = await db.query('sales', orderBy: 'sale_date DESC');
    return results.map((e) => SaleModel.fromMap(e)).toList();
  }
}

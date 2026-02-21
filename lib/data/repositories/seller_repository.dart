import '../database/database_helper.dart';
import '../models/seller_model.dart';
import '../../domain/entities/seller.dart';

class SellerRepository {
  final dbHelper = DatabaseHelper.instance;

  Future<int> insertSeller(Seller seller) async {
    final db = await dbHelper.database;
    final model = SellerModel(
      id: seller.id,
      name: seller.name,
      phone: seller.phone,
      address: seller.address,
      nid: seller.nid,
      createdAt: seller.createdAt,
    );
    return await db.insert('sellers', model.toMap());
  }

  Future<int> updateSeller(Seller seller) async {
    final db = await dbHelper.database;
    final model = SellerModel(
      id: seller.id,
      name: seller.name,
      phone: seller.phone,
      address: seller.address,
      nid: seller.nid,
      createdAt: seller.createdAt,
    );
    return await db.update(
      'sellers',
      model.toMap(),
      where: 'id = ?',
      whereArgs: [seller.id],
    );
  }

  Future<List<Seller>> getAllSellers() async {
    final db = await dbHelper.database;
    final results = await db.query('sellers', orderBy: 'name ASC');
    return results.map((e) => SellerModel.fromMap(e)).toList();
  }
}

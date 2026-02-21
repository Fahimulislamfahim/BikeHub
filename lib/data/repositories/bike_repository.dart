import '../database/database_helper.dart';
import '../models/bike_model.dart';
import '../../domain/entities/bike.dart';

class BikeRepository {
  final dbHelper = DatabaseHelper.instance;

  Future<int> insertBike(Bike bike) async {
    final db = await dbHelper.database;
    final model = BikeModel(
      id: bike.id,
      brand: bike.brand,
      model: bike.model,
      year: bike.year,
      color: bike.color,
      registrationNo: bike.registrationNo,
      engineNo: bike.engineNo,
      chassisNo: bike.chassisNo,
      purchasePrice: bike.purchasePrice,
      purchaseDate: bike.purchaseDate,
      sellerId: bike.sellerId,
      initialConditionNotes: bike.initialConditionNotes,
      status: bike.status,
      imagePath: bike.imagePath,
    );
    return await db.insert('bikes', model.toMap());
  }

  Future<int> updateBike(Bike bike) async {
    final db = await dbHelper.database;
    final model = BikeModel(
      id: bike.id,
      brand: bike.brand,
      model: bike.model,
      year: bike.year,
      color: bike.color,
      registrationNo: bike.registrationNo,
      engineNo: bike.engineNo,
      chassisNo: bike.chassisNo,
      purchasePrice: bike.purchasePrice,
      purchaseDate: bike.purchaseDate,
      sellerId: bike.sellerId,
      initialConditionNotes: bike.initialConditionNotes,
      status: bike.status,
      imagePath: bike.imagePath,
    );
    return await db.update(
      'bikes',
      model.toMap(),
      where: 'id = ?',
      whereArgs: [bike.id],
    );
  }

  Future<int> deleteBike(int id) async {
    final db = await dbHelper.database;
    return await db.delete('bikes', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Bike>> getAllBikes() async {
    final db = await dbHelper.database;
    final results = await db.query('bikes', orderBy: 'id DESC');
    return results.map((e) => BikeModel.fromMap(e)).toList();
  }
}

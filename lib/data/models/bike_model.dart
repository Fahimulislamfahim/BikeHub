import '../../domain/entities/bike.dart';

class BikeModel extends Bike {
  BikeModel({
    super.id,
    required super.brand,
    required super.model,
    required super.year,
    super.color,
    required super.registrationNo,
    super.engineNo,
    super.chassisNo,
    required super.purchasePrice,
    required super.purchaseDate,
    super.sellerId,
    super.initialConditionNotes,
    super.status = 'Available',
    super.imagePath,
  });

  factory BikeModel.fromMap(Map<String, dynamic> map) {
    return BikeModel(
      id: map['id'],
      brand: map['brand'],
      model: map['model'],
      year: map['year'],
      color: map['color'],
      registrationNo: map['registration_no'],
      engineNo: map['engine_no'],
      chassisNo: map['chassis_no'],
      purchasePrice: map['purchase_price'],
      purchaseDate: DateTime.parse(map['purchase_date']),
      sellerId: map['seller_id'],
      initialConditionNotes: map['initial_condition_notes'],
      status: map['status'],
      imagePath: map['image_path'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'brand': brand,
      'model': model,
      'year': year,
      'color': color,
      'registration_no': registrationNo,
      'engine_no': engineNo,
      'chassis_no': chassisNo,
      'purchase_price': purchasePrice,
      'purchase_date': purchaseDate.toIso8601String(),
      'seller_id': sellerId,
      'initial_condition_notes': initialConditionNotes,
      'status': status,
      'image_path': imagePath,
    };
  }
}

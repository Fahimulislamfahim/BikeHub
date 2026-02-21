class Bike {
  final int? id;
  final String brand;
  final String model;
  final int year;
  final String? color;
  final String registrationNo;
  final String? engineNo;
  final String? chassisNo;
  final double purchasePrice;
  final DateTime purchaseDate;
  final int? sellerId;
  final String? initialConditionNotes;
  final String status; // 'Available', 'In Repair', 'Sold'
  final String? imagePath;

  Bike({
    this.id,
    required this.brand,
    required this.model,
    required this.year,
    this.color,
    required this.registrationNo,
    this.engineNo,
    this.chassisNo,
    required this.purchasePrice,
    required this.purchaseDate,
    this.sellerId,
    this.initialConditionNotes,
    this.status = 'Available',
    this.imagePath,
  });

  Bike copyWith({
    String? status,
  }) {
    return Bike(
      id: id,
      brand: brand,
      model: model,
      year: year,
      color: color,
      registrationNo: registrationNo,
      engineNo: engineNo,
      chassisNo: chassisNo,
      purchasePrice: purchasePrice,
      purchaseDate: purchaseDate,
      sellerId: sellerId,
      initialConditionNotes: initialConditionNotes,
      status: status ?? this.status,
      imagePath: imagePath,
    );
  }
}

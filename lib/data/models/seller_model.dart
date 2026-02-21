import '../../domain/entities/seller.dart';

class SellerModel extends Seller {
  SellerModel({
    super.id,
    required super.name,
    required super.phone,
    super.address,
    super.nid,
    required super.createdAt,
  });

  factory SellerModel.fromMap(Map<String, dynamic> map) {
    return SellerModel(
      id: map['id'],
      name: map['name'],
      phone: map['phone'],
      address: map['address'],
      nid: map['nid'],
      createdAt: DateTime.parse(map['created_at']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'phone': phone,
      'address': address,
      'nid': nid,
      'created_at': createdAt.toIso8601String(),
    };
  }
}

class Seller {
  final int? id;
  final String name;
  final String phone;
  final String? address;
  final String? nid;
  final DateTime createdAt;

  Seller({
    this.id,
    required this.name,
    required this.phone,
    this.address,
    this.nid,
    required this.createdAt,
  });
}

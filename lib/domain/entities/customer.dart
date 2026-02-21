class Customer {
  final int? id;
  final String name;
  final String phone;
  final String? address;
  final String? nid;
  final DateTime createdAt;

  Customer({
    this.id,
    required this.name,
    required this.phone,
    this.address,
    this.nid,
    required this.createdAt,
  });
}

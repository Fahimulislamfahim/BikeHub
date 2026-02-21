import '../../data/repositories/seller_repository.dart';
import '../entities/seller.dart';

class SellerUseCase {
  final SellerRepository repository;

  SellerUseCase(this.repository);

  Future<List<Seller>> getSellers() {
    return repository.getAllSellers();
  }

  Future<void> addSeller({
    required String name,
    required String phone,
    String? address,
    String? nid,
  }) async {
    final seller = Seller(
      name: name,
      phone: phone,
      address: address,
      nid: nid,
      createdAt: DateTime.now(),
    );
    await repository.insertSeller(seller);
  }

  Future<void> updateSeller(Seller seller) async {
    await repository.updateSeller(seller);
  }
}

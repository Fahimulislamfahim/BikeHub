import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/seller.dart';
import '../../domain/usecases/seller_usecase.dart';
import '../../data/repositories/seller_repository.dart';

final sellerUseCaseProvider = Provider<SellerUseCase>((ref) {
  final repo = SellerRepository();
  return SellerUseCase(repo);
});

final sellersProvider = AsyncNotifierProvider<SellersNotifier, List<Seller>>(() => SellersNotifier());

class SellersNotifier extends AsyncNotifier<List<Seller>> {
  @override
  FutureOr<List<Seller>> build() async {
    return _loadSellers();
  }

  Future<List<Seller>> _loadSellers() async {
    final useCase = ref.read(sellerUseCaseProvider);
    return await useCase.getSellers();
  }

  Future<void> addSeller(String name, String phone, String? address, String? nid) async {
    final useCase = ref.read(sellerUseCaseProvider);
    await useCase.addSeller(name: name, phone: phone, address: address, nid: nid);
    ref.invalidateSelf(); // Triggers a rebuild
  }

  Future<void> updateSeller(Seller seller) async {
    final useCase = ref.read(sellerUseCaseProvider);
    await useCase.updateSeller(seller);
    ref.invalidateSelf();
  }
}

import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/sale.dart';
import '../../domain/usecases/sale_usecase.dart';
import '../../data/repositories/sale_repository.dart';
import '../../data/repositories/installment_repository.dart';
import '../../data/repositories/bike_repository.dart';
import '../providers/bike_provider.dart';

final saleUseCaseProvider = Provider<SaleUseCase>((ref) {
  return SaleUseCase(
    SaleRepository(),
    InstallmentRepository(),
    BikeRepository(),
    ref.read(bikeUseCaseProvider),
  );
});

final salesProvider = AsyncNotifierProvider<SalesNotifier, List<Sale>>(SalesNotifier.new);

class SalesNotifier extends AsyncNotifier<List<Sale>> {
  @override
  FutureOr<List<Sale>> build() async {
    return ref.read(saleUseCaseProvider).getSales();
  }

  Future<void> sellBike({
    required int bikeId,
    required double purchasePrice,
    required int customerId,
    required double sellingPrice,
    required String paymentType,
    double? advancePaid,
    double? discount,
    int? userId,
    int? installmentMonths,
  }) async {
    await ref.read(saleUseCaseProvider).sellBike(
      bikeId: bikeId,
      purchasePrice: purchasePrice,
      customerId: customerId,
      sellingPrice: sellingPrice,
      paymentType: paymentType,
      advancePaid: advancePaid,
      discount: discount,
      userId: userId,
      installmentMonths: installmentMonths,
    );
    ref.invalidateSelf();
    ref.invalidate(bikesProvider); // Refresh inventory status
  }
}

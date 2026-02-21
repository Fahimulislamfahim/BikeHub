import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/installment.dart';
import '../../data/repositories/installment_repository.dart';

final installmentRepoProvider = Provider((ref) => InstallmentRepository());

final installmentsForSaleProvider = FutureProvider.family<List<Installment>, int>((ref, saleId) {
  return ref.read(installmentRepoProvider).getInstallmentsForSale(saleId);
});

class InstallmentService {
  final Ref ref;
  InstallmentService(this.ref);

  Future<void> markAsPaid(int id, int saleId) async {
    await ref.read(installmentRepoProvider).updateInstallmentStatus(id, 'Paid', DateTime.now());
    ref.invalidate(installmentsForSaleProvider(saleId));
  }
}

final installmentServiceProvider = Provider((ref) => InstallmentService(ref));

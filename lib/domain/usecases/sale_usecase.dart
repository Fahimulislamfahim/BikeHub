import '../../data/repositories/sale_repository.dart';
import '../../data/repositories/installment_repository.dart';
import '../../data/repositories/bike_repository.dart';
import '../../domain/usecases/bike_usecase.dart';
import '../entities/sale.dart';
import '../entities/installment.dart';

class SaleUseCase {
  final SaleRepository saleRepo;
  final InstallmentRepository installmentRepo;
  final BikeRepository bikeRepo;
  final BikeUseCase bikeUseCase;

  SaleUseCase(this.saleRepo, this.installmentRepo, this.bikeRepo, this.bikeUseCase);

  Future<void> sellBike({
    required int bikeId,
    required double purchasePrice,
    required int customerId,
    required double sellingPrice,
    required String paymentType, // 'Cash' or 'Installment'
    double? advancePaid,
    double? discount,
    int? userId,
    int? installmentMonths, // required if Installment
  }) async {
    // 1. Calculate Investment
    final investmentSnapshot = await bikeUseCase.calculateTotalInvestment(bikeId, purchasePrice);
    
    // 2. Calculate Profit
    final profit = sellingPrice - investmentSnapshot - (discount ?? 0.0);

    // 3. Create Sale
    final sale = Sale(
      bikeId: bikeId,
      customerId: customerId,
      sellingPrice: sellingPrice,
      totalInvestmentSnapshot: investmentSnapshot,
      totalProfit: profit,
      paymentType: paymentType,
      advancePaid: advancePaid,
      discount: discount,
      saleDate: DateTime.now(),
      createdBy: userId,
    );
    final saleId = await saleRepo.insertSale(sale);

    // 4. Generate Installments if needed
    if (paymentType == 'Installment' && installmentMonths != null && installmentMonths > 0) {
      final remainingAmount = sellingPrice - (advancePaid ?? 0.0) - (discount ?? 0.0);
      final amountPerMonth = remainingAmount / installmentMonths;
      
      List<Installment> installments = [];
      DateTime baseDate = DateTime.now();
      for (int i = 1; i <= installmentMonths; i++) {
        installments.add(
          Installment(
            saleId: saleId,
            installmentNo: i,
            dueDate: DateTime(baseDate.year, baseDate.month + i, baseDate.day),
            amount: amountPerMonth,
            paidStatus: 'Unpaid',
          )
        );
      }
      await installmentRepo.insertInstallments(installments);
    }

    // 5. Update Bike Status to 'Sold'
    final bikes = await bikeRepo.getAllBikes();
    final targetBike = bikes.firstWhere((b) => b.id == bikeId);
    final updatedBike = targetBike; // We need a copyWith or we can construct a new one
    // We update manually via raw SQL or an update method.
    // The standard updateBike in repository uses the whole object.
    await bikeRepo.updateBike(
      targetBike.copyWith(status: 'Sold') // assuming we add copyWith
    );
  }

  Future<List<Sale>> getSales() {
    return saleRepo.getAllSales();
  }
}

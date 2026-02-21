import '../../data/repositories/bike_repository.dart';
import '../../data/repositories/expense_repository.dart';
import '../entities/bike.dart';
import '../entities/expense.dart';

class BikeUseCase {
  final BikeRepository bikeRepository;
  final ExpenseRepository expenseRepository;

  BikeUseCase(this.bikeRepository, this.expenseRepository);

  Future<List<Bike>> getAllBikes() {
    return bikeRepository.getAllBikes();
  }

  Future<void> addBike({
    required String brand,
    required String model,
    required int year,
    String? color,
    required String registrationNo,
    String? engineNo,
    String? chassisNo,
    required double purchasePrice,
    required DateTime purchaseDate,
    int? sellerId,
    String? initialConditionNotes,
    String? imagePath,
  }) async {
    final bike = Bike(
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
      status: 'Available',
      imagePath: imagePath,
    );
    await bikeRepository.insertBike(bike);
  }

  Future<void> updateBike(Bike bike) async {
    await bikeRepository.updateBike(bike);
  }

  Future<void> deleteBike(int id) async {
    await bikeRepository.deleteBike(id);
  }

  Future<double> calculateTotalInvestment(int bikeId, double purchasePrice) async {
    final expenses = await expenseRepository.getExpensesForBike(bikeId);
    final totalExpenses = expenses.fold(0.0, (sum, exp) => sum + exp.amount);
    return purchasePrice + totalExpenses;
  }
}

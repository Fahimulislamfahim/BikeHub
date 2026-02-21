import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/bike.dart';
import '../../domain/usecases/bike_usecase.dart';
import '../../data/repositories/bike_repository.dart';
import '../../data/repositories/expense_repository.dart';

final bikeUseCaseProvider = Provider<BikeUseCase>((ref) {
  return BikeUseCase(BikeRepository(), ExpenseRepository());
});

class BikesNotifier extends AsyncNotifier<List<Bike>> {
  @override
  FutureOr<List<Bike>> build() async {
    return ref.read(bikeUseCaseProvider).getAllBikes();
  }

  Future<void> addBike(Bike bike) async {
    await ref.read(bikeUseCaseProvider).addBike(
      brand: bike.brand,
      model: bike.model,
      year: bike.year,
      registrationNo: bike.registrationNo,
      purchasePrice: bike.purchasePrice,
      purchaseDate: bike.purchaseDate,
      color: bike.color,
      engineNo: bike.engineNo,
      chassisNo: bike.chassisNo,
      sellerId: bike.sellerId,
      initialConditionNotes: bike.initialConditionNotes,
      imagePath: bike.imagePath,
    );
    ref.invalidateSelf();
  }

  Future<void> updateBike(Bike bike) async {
    await ref.read(bikeUseCaseProvider).updateBike(bike);
    ref.invalidateSelf();
  }

  Future<void> deleteBike(int id) async {
    await ref.read(bikeUseCaseProvider).deleteBike(id);
    ref.invalidateSelf();
  }

  Future<double> getInvestment(int bikeId, double purchasePrice) {
    return ref.read(bikeUseCaseProvider).calculateTotalInvestment(bikeId, purchasePrice);
  }
}

final bikesProvider = AsyncNotifierProvider<BikesNotifier, List<Bike>>(BikesNotifier.new);

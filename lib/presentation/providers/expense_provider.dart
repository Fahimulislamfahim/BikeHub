import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/expense.dart';
import '../../domain/usecases/expense_usecase.dart';
import '../../data/repositories/expense_repository.dart';

final expenseUseCaseProvider = Provider<ExpenseUseCase>((ref) {
  return ExpenseUseCase(ExpenseRepository());
});

final expensesProvider = FutureProvider.family<List<Expense>, int>((ref, bikeId) {
  return ref.read(expenseUseCaseProvider).getExpensesForBike(bikeId);
});

class ExpenseService {
  final Ref ref;
  ExpenseService(this.ref);

  Future<void> addExpense(int bikeId, String type, String? desc, double amount, DateTime date) async {
    await ref.read(expenseUseCaseProvider).addExpense(bikeId, type, desc, amount, date);
    ref.invalidate(expensesProvider(bikeId));
  }

  Future<void> deleteExpense(int id, int bikeId) async {
    await ref.read(expenseUseCaseProvider).deleteExpense(id);
    ref.invalidate(expensesProvider(bikeId));
  }
}

final expenseServiceProvider = Provider((ref) => ExpenseService(ref));

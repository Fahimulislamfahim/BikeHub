import '../../data/repositories/expense_repository.dart';
import '../entities/expense.dart';

class ExpenseUseCase {
  final ExpenseRepository repository;

  ExpenseUseCase(this.repository);

  Future<List<Expense>> getExpensesForBike(int bikeId) {
    return repository.getExpensesForBike(bikeId);
  }

  Future<void> addExpense(int bikeId, String type, String? description, double amount, DateTime date) async {
    final expense = Expense(
      bikeId: bikeId,
      expenseType: type,
      description: description,
      amount: amount,
      expenseDate: date,
    );
    await repository.insertExpense(expense);
  }

  Future<void> deleteExpense(int id) async {
    await repository.deleteExpense(id);
  }
}

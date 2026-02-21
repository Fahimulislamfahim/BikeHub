import '../database/database_helper.dart';
import '../models/expense_model.dart';
import '../../domain/entities/expense.dart';

class ExpenseRepository {
  final dbHelper = DatabaseHelper.instance;

  Future<int> insertExpense(Expense expense) async {
    final db = await dbHelper.database;
    final model = ExpenseModel(
      id: expense.id,
      bikeId: expense.bikeId,
      expenseType: expense.expenseType,
      description: expense.description,
      amount: expense.amount,
      expenseDate: expense.expenseDate,
    );
    return await db.insert('expenses', model.toMap());
  }

  Future<int> deleteExpense(int id) async {
    final db = await dbHelper.database;
    return await db.delete('expenses', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Expense>> getExpensesForBike(int bikeId) async {
    final db = await dbHelper.database;
    final results = await db.query('expenses', where: 'bike_id = ?', whereArgs: [bikeId]);
    return results.map((e) => ExpenseModel.fromMap(e)).toList();
  }
}

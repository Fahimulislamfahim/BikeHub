import '../../domain/entities/expense.dart';

class ExpenseModel extends Expense {
  ExpenseModel({
    super.id,
    required super.bikeId,
    required super.expenseType,
    super.description,
    required super.amount,
    required super.expenseDate,
  });

  factory ExpenseModel.fromMap(Map<String, dynamic> map) {
    return ExpenseModel(
      id: map['id'],
      bikeId: map['bike_id'],
      expenseType: map['expense_type'],
      description: map['description'],
      amount: map['amount'],
      expenseDate: DateTime.parse(map['expense_date']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'bike_id': bikeId,
      'expense_type': expenseType,
      'description': description,
      'amount': amount,
      'expense_date': expenseDate.toIso8601String(),
    };
  }
}

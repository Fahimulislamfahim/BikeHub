class Expense {
  final int? id;
  final int bikeId;
  final String expenseType; // 'Repair', 'Parts', 'Painting', 'Paperwork', 'Other'
  final String? description;
  final double amount;
  final DateTime expenseDate;

  Expense({
    this.id,
    required this.bikeId,
    required this.expenseType,
    this.description,
    required this.amount,
    required this.expenseDate,
  });
}

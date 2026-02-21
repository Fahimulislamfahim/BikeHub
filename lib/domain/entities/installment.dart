class Installment {
  final int? id;
  final int saleId;
  final int installmentNo;
  final DateTime dueDate;
  final double amount;
  final String paidStatus; // 'Paid', 'Unpaid'
  final DateTime? paidDate;

  Installment({
    this.id,
    required this.saleId,
    required this.installmentNo,
    required this.dueDate,
    required this.amount,
    required this.paidStatus,
    this.paidDate,
  });
}

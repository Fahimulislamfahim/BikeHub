import '../../domain/entities/installment.dart';

class InstallmentModel extends Installment {
  InstallmentModel({
    super.id,
    required super.saleId,
    required super.installmentNo,
    required super.dueDate,
    required super.amount,
    required super.paidStatus,
    super.paidDate,
  });

  factory InstallmentModel.fromMap(Map<String, dynamic> map) {
    return InstallmentModel(
      id: map['id'],
      saleId: map['sale_id'],
      installmentNo: map['installment_no'],
      dueDate: DateTime.parse(map['due_date']),
      amount: map['amount'],
      paidStatus: map['paid_status'],
      paidDate: map['paid_date'] != null ? DateTime.parse(map['paid_date']) : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'sale_id': saleId,
      'installment_no': installmentNo,
      'due_date': dueDate.toIso8601String(),
      'amount': amount,
      'paid_status': paidStatus,
      'paid_date': paidDate?.toIso8601String(),
    };
  }
}

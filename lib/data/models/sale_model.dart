import '../../domain/entities/sale.dart';

class SaleModel extends Sale {
  SaleModel({
    super.id,
    required super.bikeId,
    required super.customerId,
    required super.sellingPrice,
    required super.totalInvestmentSnapshot,
    required super.totalProfit,
    required super.paymentType,
    super.advancePaid,
    super.discount,
    required super.saleDate,
    super.createdBy,
  });

  factory SaleModel.fromMap(Map<String, dynamic> map) {
    return SaleModel(
      id: map['id'],
      bikeId: map['bike_id'],
      customerId: map['customer_id'],
      sellingPrice: map['selling_price'],
      totalInvestmentSnapshot: map['total_investment_snapshot'],
      totalProfit: map['total_profit'],
      paymentType: map['payment_type'],
      advancePaid: map['advance_paid'],
      discount: map['discount'],
      saleDate: DateTime.parse(map['sale_date']),
      createdBy: map['created_by'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'bike_id': bikeId,
      'customer_id': customerId,
      'selling_price': sellingPrice,
      'total_investment_snapshot': totalInvestmentSnapshot,
      'total_profit': totalProfit,
      'payment_type': paymentType,
      'advance_paid': advancePaid,
      'discount': discount,
      'sale_date': saleDate.toIso8601String(),
      'created_by': createdBy,
    };
  }
}

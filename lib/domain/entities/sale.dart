class Sale {
  final int? id;
  final int bikeId;
  final int customerId;
  final double sellingPrice;
  final double totalInvestmentSnapshot;
  final double totalProfit;
  final String paymentType; // 'Cash', 'Installment'
  final double? advancePaid;
  final double? discount;
  final DateTime saleDate;
  final int? createdBy; // user ID

  Sale({
    this.id,
    required this.bikeId,
    required this.customerId,
    required this.sellingPrice,
    required this.totalInvestmentSnapshot,
    required this.totalProfit,
    required this.paymentType,
    this.advancePaid,
    this.discount,
    required this.saleDate,
    this.createdBy,
  });
}

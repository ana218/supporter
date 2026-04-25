class FinancialModel {
  final String? id;
  final String? name;
  final double? totalAmount;
  final double? amountPaid;
  final String? currency;
  final String? startDate;
  final String? endDate;
  final String? nextPaymentDate;
  final List<InstallmentModel> installments;

  const FinancialModel({
    this.id,
    this.name,
    this.totalAmount,
    this.amountPaid,
    this.currency,
    this.startDate,
    this.endDate,
    this.nextPaymentDate,
    this.installments = const [],
  });

  double get amountRemaining => (totalAmount ?? 0) - (amountPaid ?? 0);

  double get progress =>
      (totalAmount ?? 0) > 0 ? (amountPaid ?? 0) / totalAmount! : 0;
}

class InstallmentModel {
  final String? id;
  final String? date;
  final double? amount;
  final String? currency;
  final bool isPaid;

  const InstallmentModel({
    this.id,
    this.date,
    this.amount,
    this.currency,
    this.isPaid = false,
  });
}

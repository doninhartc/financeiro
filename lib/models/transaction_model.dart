class TransactionModel {
  final String title;
  final double value;
  final bool isIncome; // true para receita, false para despesa

  TransactionModel({
    required this.title,
    required this.value,
    required this.isIncome,
  });
}
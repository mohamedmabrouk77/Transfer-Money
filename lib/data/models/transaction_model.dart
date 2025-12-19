class TransactionModel {
  final String title;
  final double amount;
  final String date;
  final bool isOut;

  TransactionModel({
    required this.title,
    required this.amount,
    required this.date,
    required this.isOut,
  });
}
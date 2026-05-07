class Fee {
  final String id;
  final String title;
  final double amount;
  final String dueDate;
  final String status; // paid, pending, overdue
  final String? paidDate;
  final String? transactionId;

  const Fee({
    required this.id,
    required this.title,
    required this.amount,
    required this.dueDate,
    required this.status,
    this.paidDate,
    this.transactionId,
  });
}

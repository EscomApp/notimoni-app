class DashboardStats {
  final double totalIncome;
  final double totalExpense;
  final double balance;

  DashboardStats({
    required this.totalIncome,
    required this.totalExpense,
    required this.balance,
  });

  factory DashboardStats.fromJson(Map<String, dynamic> json) {
    return DashboardStats(
      totalIncome: (json['total_income'] ?? 0).toDouble(),
      totalExpense: (json['total_expense'] ?? 0).toDouble(),
      balance: (json['balance'] ?? 0).toDouble(),
    );
  }
}

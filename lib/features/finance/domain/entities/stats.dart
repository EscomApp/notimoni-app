import 'package:equatable/equatable.dart';

class CategoryStat extends Equatable {
  const CategoryStat({required this.categoryId, required this.total});
  final String categoryId;
  final double total;

  @override
  List<Object?> get props => [categoryId, total];
}

class MonthStat extends Equatable {
  const MonthStat({
    required this.year,
    required this.month,
    required this.incomeTotal,
    required this.expenseTotal,
  });

  final int year;
  final int month;
  final double incomeTotal;
  final double expenseTotal;

  @override
  List<Object?> get props => [year, month, incomeTotal, expenseTotal];
}

class DashboardStat extends Equatable {
  const DashboardStat({
    required this.balance,
    required this.totalIncome,
    required this.totalExpense,
  });

  final double balance;
  final double totalIncome;
  final double totalExpense;

  @override
  List<Object?> get props => [balance, totalIncome, totalExpense];
}


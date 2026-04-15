part of 'transaction_bloc.dart';

class TransactionState extends Equatable {
  const TransactionState({
    this.transactions = const [],
    this.plannedTransactions = const [],
    this.categories = const [],
    this.categoryKeywords = const {},
  });

  final List<TransactionItem> transactions;
  final List<PlannedTransaction> plannedTransactions;
  final List<String> categories;
  final Map<String, List<String>> categoryKeywords;

  double get totalIncome => transactions
      .where((item) => item.type == TransactionType.income)
      .fold(0, (sum, item) => sum + item.amount);

  double get totalExpense => transactions
      .where((item) => item.type == TransactionType.expense)
      .fold(0, (sum, item) => sum + item.amount);

  double get balance => totalIncome - totalExpense;

  TransactionState copyWith({
    List<TransactionItem>? transactions,
    List<PlannedTransaction>? plannedTransactions,
    List<String>? categories,
    Map<String, List<String>>? categoryKeywords,
  }) {
    return TransactionState(
      transactions: transactions ?? this.transactions,
      plannedTransactions: plannedTransactions ?? this.plannedTransactions,
      categories: categories ?? this.categories,
      categoryKeywords: categoryKeywords ?? this.categoryKeywords,
    );
  }

  @override
  List<Object?> get props => [
    transactions,
    plannedTransactions,
    categories,
    categoryKeywords,
  ];
}

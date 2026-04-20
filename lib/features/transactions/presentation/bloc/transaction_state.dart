part of 'transaction_bloc.dart';

class TransactionState extends Equatable {
  const TransactionState({
    this.transactions = const [],
    this.plannedTransactions = const [],
    this.categories = const [],
    this.categoryKeywords = const {},

    // 🔥 NEW RPC STATE
    this.totalIncome = 0,
    this.totalExpense = 0,
    this.balance = 0,
    this.isStatsLoading = false,
  });

  final List<TransactionItem> transactions;
  final List<PlannedTransaction> plannedTransactions;
  final List<String> categories;
  final Map<String, List<String>> categoryKeywords;

  
  // 🔥 RPC VALUES
  final double totalIncome;
  final double totalExpense;
  final double balance;

  final bool isStatsLoading;

  // double get totalIncome => transactions
  //     .where((item) => item.type == TransactionType.income)
  //     .fold(0, (sum, item) => sum + item.amount);

  // double get totalExpense => transactions
  //     .where((item) => item.type == TransactionType.expense)
  //     .fold(0, (sum, item) => sum + item.amount);

  // double get balance => totalIncome - totalExpense;

  TransactionState copyWith({
    List<TransactionItem>? transactions,
    List<PlannedTransaction>? plannedTransactions,
    List<String>? categories,
    Map<String, List<String>>? categoryKeywords,


    double? totalIncome,
    double? totalExpense,
    double? balance,
    bool? isStatsLoading,
  }) {
    return TransactionState(
      transactions: transactions ?? this.transactions,
      plannedTransactions: plannedTransactions ?? this.plannedTransactions,
      categories: categories ?? this.categories,
      categoryKeywords: categoryKeywords ?? this.categoryKeywords,

      totalIncome: totalIncome ?? this.totalIncome,
    totalExpense: totalExpense ?? this.totalExpense,
    balance: balance ?? this.balance,
    isStatsLoading: isStatsLoading ?? this.isStatsLoading,
    );
  }

  @override
  List<Object?> get props => [
    transactions,
    plannedTransactions,
    categories,
    categoryKeywords,
    totalIncome,
    totalExpense,
    balance,
    isStatsLoading,
  ];
}

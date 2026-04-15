import 'package:flutter/material.dart';
import 'package:ivoire_finance/core/theme/app_colors.dart';
import 'package:ivoire_finance/core/utils/fcfa_formatter.dart';
import 'package:ivoire_finance/features/transactions/domain/entities/transaction_item.dart';

class TransactionTile extends StatelessWidget {
  const TransactionTile({super.key, required this.item});
  final TransactionItem item;

  @override
  Widget build(BuildContext context) {
    final isIncome = item.type == TransactionType.income;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      tileColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        item.category,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(item.note.isEmpty ? 'Sans note' : item.note),
      trailing: Text(
        '${isIncome ? '+' : '-'}${formatFcfa(item.amount)}',
        style: TextStyle(
          color: isIncome ? AppColors.income : AppColors.expense,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

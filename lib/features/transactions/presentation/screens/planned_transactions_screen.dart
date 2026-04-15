import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:ivoire_finance/core/utils/fcfa_formatter.dart';
import 'package:ivoire_finance/features/transactions/domain/entities/planned_transaction.dart';
import 'package:ivoire_finance/features/transactions/domain/entities/transaction_item.dart';
import 'package:ivoire_finance/features/transactions/presentation/bloc/transaction_bloc.dart';

class PlannedTransactionsScreen extends StatelessWidget {
  const PlannedTransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<TransactionBloc, TransactionState>(
        builder: (_, state) {
          return SafeArea(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: state.plannedTransactions.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) {
                final item = state.plannedTransactions[i];
                return Slidable(
                  key: ValueKey(item.id),
                  startActionPane: ActionPane(
                    motion: const StretchMotion(),
                    children: [
                      SlidableAction(
                        onPressed: (_) => context.read<TransactionBloc>().add(
                          MarkPlannedCompletedEvent(item.id),
                        ),
                        backgroundColor: Colors.green,
                        icon: Icons.check,
                      ),
                    ],
                  ),
                  endActionPane: ActionPane(
                    motion: const StretchMotion(),
                    children: [
                      SlidableAction(
                        onPressed: (_) => context.read<TransactionBloc>().add(
                          DeletePlannedTransactionEvent(item.id),
                        ),
                        backgroundColor: Colors.red,
                        icon: Icons.delete,
                      ),
                    ],
                  ),
                  child: ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    tileColor: Colors.white,
                    title: Text(item.category),
                    subtitle: Text(item.completed ? 'Complete' : 'Pending'),
                    trailing: Text(formatFcfa(item.amount)),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addPlanned(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _addPlanned(BuildContext context) async {
    final amountCtrl = TextEditingController();
    final noteCtrl = TextEditingController();
    TransactionType type = TransactionType.expense;
    String category = context.read<TransactionBloc>().state.categories.first;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) => Padding(
            padding: EdgeInsets.fromLTRB(
              16,
              16,
              16,
              MediaQuery.of(ctx).viewInsets.bottom + 16,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: amountCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Montant'),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: category,
                  items: context
                      .read<TransactionBloc>()
                      .state
                      .categories
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (value) => setModalState(() => category = value!),
                ),
                const SizedBox(height: 10),
                SegmentedButton<TransactionType>(
                  segments: const [
                    ButtonSegment(
                      value: TransactionType.expense,
                      label: Text('Depense'),
                    ),
                    ButtonSegment(
                      value: TransactionType.income,
                      label: Text('Revenu'),
                    ),
                  ],
                  selected: {type},
                  onSelectionChanged: (set) =>
                      setModalState(() => type = set.first),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: noteCtrl,
                  decoration: const InputDecoration(labelText: 'Note'),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () {
                    context.read<TransactionBloc>().add(
                      AddPlannedTransactionEvent(
                        PlannedTransaction(
                          id: _id(),
                          type: type,
                          amount: double.tryParse(amountCtrl.text) ?? 0,
                          category: category,
                          note: noteCtrl.text,
                          date: DateTime.now(),
                          completed: false,
                        ),
                      ),
                    );
                    Navigator.pop(ctx);
                  },
                  child: const Text('Ajouter'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

String _id() =>
    '${DateTime.now().millisecondsSinceEpoch}-${Random().nextInt(999)}';

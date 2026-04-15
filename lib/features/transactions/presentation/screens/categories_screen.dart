import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivoire_finance/features/transactions/presentation/bloc/transaction_bloc.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<TransactionBloc, TransactionState>(
        builder: (_, state) {
          return SafeArea(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.categories.length,
              itemBuilder: (_, i) {
                final category = state.categories[i];
                final keywords = state.categoryKeywords[category] ?? [];
                return Card(
                  child: ListTile(
                    title: Text(category),
                    subtitle: Text(keywords.join(', ')),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddCategory(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _showAddCategory(BuildContext context) async {
    final nameCtrl = TextEditingController();
    final keywordCtrl = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Nouvelle categorie'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Nom'),
            ),
            TextField(
              controller: keywordCtrl,
              decoration: const InputDecoration(
                labelText: 'Mots-cles (separes par virgule)',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () {
              context.read<TransactionBloc>().add(
                AddCategoryEvent(
                  name: nameCtrl.text.trim(),
                  keywords: keywordCtrl.text
                      .split(',')
                      .map((e) => e.trim())
                      .toList(),
                ),
              );
              Navigator.pop(ctx);
            },
            child: const Text('Ajouter'),
          ),
        ],
      ),
    );
  }
}

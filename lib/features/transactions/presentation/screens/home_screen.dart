import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivoire_finance/core/theme/app_colors.dart';
import 'package:ivoire_finance/core/utils/fcfa_formatter.dart';
import 'package:ivoire_finance/features/transactions/presentation/bloc/transaction_bloc.dart';
import 'package:ivoire_finance/features/transactions/presentation/widgets/fancy_button.dart';
import 'package:ivoire_finance/features/transactions/presentation/widgets/fancy_card.dart';
import 'package:ivoire_finance/features/transactions/presentation/widgets/metric_card.dart';
import 'package:ivoire_finance/features/transactions/presentation/widgets/transaction_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TransactionBloc, TransactionState>(
      builder: (_, state) {
        final latest = state.transactions.take(5).toList();
        return SafeArea(
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 20,
                      offset: Offset(0, -55), // 👈 ombre vers le haut
                    ),
                  ],
        ),
                child: FancyCard())
              // Positioned.fill(
              //   child: Container(), // ou background
              // ),
           
            // ListView(
            //   padding: const EdgeInsets.all(20),
            //   children: [
            //     Text(
            //       'Solde total',
            //       style: Theme.of(context).textTheme.bodyMedium,
            //     ),
            //     const SizedBox(height: 8),
            //     Text(
            //       formatFcfa(state.balance),
            //       style: const TextStyle(
            //         fontSize: 36,
            //         fontWeight: FontWeight.w800,
            //       ),
            //     ),
            //     const SizedBox(height: 20),
            //     Row(
            //       children: [
            //         MetricCard(
            //           title: 'Revenus du mois',
            //           value: formatFcfa(state.totalIncome),
            //           color: AppColors.income,
            //         ),
            //         const SizedBox(width: 12),
            //         MetricCard(
            //           title: 'Depenses du mois',
            //           value: formatFcfa(state.totalExpense),
            //           color: AppColors.expense,
            //         ),
            //       ],
            //     ),
            //     const SizedBox(height: 24),
            //     const Text(
            //       'Dernieres transactions',
            //       style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            //     ),
            //     const SizedBox(height: 10),
            //     ...latest.map(
            //       (item) => Padding(
            //         padding: const EdgeInsets.only(bottom: 10),
            //         child: TransactionTile(item: item),
            //       ),
            //     ),
            //   ],
            // ),
          
          
          //  Positioned(
          //   bottom: 0,
          //   left: 0,
          //   right: 0,
          //   child: FancyBottomBar()
          //   ),
    //       Align(
    //         alignment: Alignment.bottomCenter,
    //         child: FancyBottomBar(),
    // ),
          ]
          ),
        );
      },
    );
  }
}

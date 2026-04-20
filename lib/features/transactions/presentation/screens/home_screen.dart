import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:notimoni/core/theme/app_colors.dart';
import 'package:notimoni/core/utils/fcfa_formatter.dart';
import 'package:notimoni/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:notimoni/features/transactions/presentation/bloc/transaction_bloc.dart';
import 'package:notimoni/features/transactions/presentation/widgets/fancy_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late int _selectedYear;
  late int _selectedMonth;

  @override
  void initState() {
    super.initState();

    
    
    final now = DateTime.now();
    _selectedYear = now.year;
    _selectedMonth = now.month - 1;

    WidgetsBinding.instance.addPostFrameCallback((_) {
    final userId = context.read<AuthBloc>().state.session?.user.id;

    if (userId != null) {
      context.read<TransactionBloc>().add(
        LoadDashboardStats(
          userId: userId,
          period: 'month',
        ),
      );

      context.read<TransactionBloc>().add(const LoadAllData());
    }
  });
  }

  @override
  Widget build(BuildContext context) {
    final authState = context.watch<AuthBloc>().state;
    final rawUsername =
        authState.session?.user.firstName ??
        authState.session?.user.email.split('@').first;
    final username =
        (rawUsername == null || rawUsername.trim().isEmpty)
            ? 'utilisateur'
            : rawUsername.trim();
    return BlocBuilder<TransactionBloc, TransactionState>(
      builder: (_, state) {
        return SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Stack(
                  children: [
                    const SizedBox(height: 270, width: double.infinity, child: FancyCard()),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // _buildHeader(username),
                          // const SizedBox(height: 5),
                          _buildMonthStrip(),
                          const SizedBox(height: 10),
                          Center(
                            child: Column(
                              children: [
                                const Text(
                                  'SOLDE ACTUEL',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.8,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  formatFcfa(state.balance),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 30,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: _StatLine(
                                    title: 'ENTRÉES',
                                    value: formatFcfa(state.totalIncome),
                                    icon: Icons.arrow_circle_up,
                                    iconColor: AppColors.income,
                                  ),
                                ),
                                Container(width: 2, height: 35, color: Colors.white.withValues(alpha: 0.22)),
                                Expanded(
                                  child: _StatLine(
                                    title: 'DÉPENSES',
                                    value: formatFcfa(state.totalExpense),
                                    icon: Icons.arrow_circle_down,
                                    iconColor: AppColors.expense,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(String username) {
    return Row(
      children: [
        const CircleAvatar(
          radius: 20,
          backgroundColor: Colors.white24,
          child: Icon(Icons.person, color: Colors.white),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            'Bonjour $username',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Iconsax.notification, color: Colors.white),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Iconsax.search_normal, color: Colors.white),
        ),
        IconButton(
          onPressed: _pickYear,
          icon: const Icon(Iconsax.calendar_1, color: Colors.white),
        ),
      ],
    );
  }

  Widget _buildMonthStrip() {
    final months = List<String>.generate(
      12,
      (index) {
        const labels = [
          'JAN',
          'FEV',
          'MAR',
          'AVR',
          'MAI',
          'JUN',
          'JUL',
          'AOU',
          'SEP',
          'OCT',
          'NOV',
          'DEC',
        ];
        return '${labels[index]} $_selectedYear';
      },
    );
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: months.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final selected = index == _selectedMonth;
          return GestureDetector(
            onTap: () => setState(() => _selectedMonth = index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
              decoration: BoxDecoration(
                color: selected ? Colors.white.withValues(alpha: 0.22) : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                months[index],
                style: TextStyle(
                  color: Colors.white.withValues(alpha: selected ? 1 : 0.72),
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _pickYear() async {
    final now = DateTime.now();
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Choisir une annee'),
          content: SizedBox(
            width: 320,
            height: 300,
            child: YearPicker(
              firstDate: DateTime(now.year - 10),
              lastDate: DateTime(now.year + 10),
              selectedDate: DateTime(_selectedYear),
              onChanged: (picked) {
                setState(() {
                  _selectedYear = picked.year;
                  _selectedMonth = _selectedYear == now.year ? now.month - 1 : 0;
                });
                Navigator.of(dialogContext).pop();
              },
            ),
          ),
        );
      },
    );
  }
}

class _StatLine extends StatelessWidget {
  const _StatLine({
    required this.title,
    required this.value,
    required this.icon,
    required this.iconColor,
  });

  final String title;
  final String value;
  final IconData icon;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: iconColor, size: 18),
        const SizedBox(width: 8),
        // Expanded(
          // child: 
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                ),
              ),
            ],
          ),
        // ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivoire_finance/core/theme/app_theme.dart';
import 'package:ivoire_finance/features/transactions/data/repositories/transaction_repository_impl.dart';
import 'package:ivoire_finance/features/transactions/presentation/bloc/transaction_bloc.dart';
import 'package:ivoire_finance/features/transactions/presentation/bloc/voice_input_bloc.dart';
import 'package:ivoire_finance/features/transactions/presentation/screens/root_screen.dart';

class IvoireFinanceApp extends StatelessWidget {
  const IvoireFinanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = TransactionRepositoryImpl();
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              TransactionBloc(repository: repository)..add(const LoadAllData()),
        ),
        BlocProvider(create: (_) => VoiceInputBloc()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Ivoire Finance',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        home: const RootScreen(),
      ),
    );
  }
}

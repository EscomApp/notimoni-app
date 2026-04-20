import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notimoni/core/di/app_providers.dart';
import 'package:notimoni/core/theme/app_theme.dart';
import 'package:notimoni/features/auth/presentation/screens/auth_gate_screen.dart';
import 'package:notimoni/features/transactions/data/datasources/local_storage_service.dart';
import 'package:notimoni/features/transactions/data/datasources/transaction_remote_datasource.dart';
import 'package:notimoni/features/transactions/data/repositories/transaction_repository_impl.dart';
import 'package:notimoni/features/transactions/presentation/bloc/transaction_bloc.dart';
import 'package:notimoni/features/transactions/presentation/bloc/voice_input_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class NotimoniApp extends StatelessWidget {
  const NotimoniApp({super.key});

  @override
  Widget build(BuildContext context) {
    final dio = Dio(
    BaseOptions(
      baseUrl: 'https://ntiwqnxtcmnjxroefejn.supabase.co',
      headers: {
        'apikey': 'TON_ANON_KEY',
        'Content-Type': 'application/json',
      },
    ),
  );
    final supabase = Supabase.instance.client;

    final remote = TransactionRemoteDataSource(supabase);


    final repository = TransactionRepositoryImpl(
      remote: remote,
    );

    return MultiRepositoryProvider(
      providers: [
        ...AppProviders.repositories(),
      ],
      child: MultiBlocProvider(
        providers: [
          ...AppProviders.blocs(),
          BlocProvider(
            create: (_) =>
                TransactionBloc(repository: repository)
                  ..add(const LoadAllData()),
          ),
          BlocProvider(create: (_) => VoiceInputBloc()),
        ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Notimoni',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        home: const AuthGateScreen(),
      ),
      ),
    );
  }
}

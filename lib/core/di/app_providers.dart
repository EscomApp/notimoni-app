import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notimoni/core/network/api_client.dart';
import 'package:notimoni/core/network/secure_token_storage.dart';
import 'package:notimoni/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:notimoni/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:notimoni/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:notimoni/features/auth/domain/repositories/auth_repository.dart';
import 'package:notimoni/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:notimoni/features/categories/data/datasources/categories_remote_data_source.dart';
import 'package:notimoni/features/categories/data/repositories/categories_repository_impl.dart';
import 'package:notimoni/features/categories/domain/repositories/categories_repository.dart';
import 'package:notimoni/features/categories/presentation/bloc/categories_bloc.dart';

class AppProviders {
  static List<RepositoryProvider> repositories() {
    return [
      RepositoryProvider<SecureTokenStorage>(create: (_) => SecureTokenStorage()),
      RepositoryProvider<ApiClient>(
        create: (ctx) => ApiClient(tokenStorage: ctx.read<SecureTokenStorage>()),
      ),
      RepositoryProvider<AuthRemoteDataSource>(
        create: (ctx) => AuthRemoteDataSource(client: ctx.read<ApiClient>()),
      ),
      RepositoryProvider<AuthLocalDataSource>(
        create: (_) => AuthLocalDataSource(),
      ),
      RepositoryProvider<AuthRepository>(
        create: (ctx) => AuthRepositoryImpl(
          remote: ctx.read<AuthRemoteDataSource>(),
          tokenStorage: ctx.read<SecureTokenStorage>(),
          local: ctx.read<AuthLocalDataSource>(),
        ),
      ),

       /// 🔥 CATEGORIES (AJOUT ICI)
      RepositoryProvider<CategoriesRemoteDataSource>(
        create: (ctx) => CategoriesRemoteDataSource(
          client: ctx.read<ApiClient>(),
        ),
      ),

      RepositoryProvider<CategoriesRepository>(
        create: (ctx) => CategoriesRepositoryImpl(
          remote: ctx.read<CategoriesRemoteDataSource>(),
        ),
      ),

     
    ];
  }

  static List<BlocProvider> blocs() {
    return [
      BlocProvider<AuthBloc>(
        create: (ctx) => AuthBloc(repository: ctx.read<AuthRepository>())
          ..add(const AuthRestoreSessionRequested()),
      ),

        /// 🔥 CATEGORIES BLOC (AJOUT ICI)
      BlocProvider<CategoriesBloc>(
        create: (ctx) => CategoriesBloc(
          repository: ctx.read<CategoriesRepository>(),
        )..add(const CategoriesLoadRequested()),
      ),
    ];
  }
}


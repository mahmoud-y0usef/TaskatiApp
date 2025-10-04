import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:taskati/core/providers/theme_provider.dart';
import 'package:taskati/features/auth/logic/auth_cubit.dart';
import 'package:taskati/features/auth/data/repo/auth_repo.dart';
import 'package:taskati/features/profile/logic/user_cubit.dart';
import 'package:taskati/features/profile/data/repo/user_repo_impl.dart';
import 'app.dart';
import 'features/auth/data/repo/auth_repo_impl.dart';
import 'features/tasks/data/repo/tasks_repo_impl.dart';
import 'features/tasks/logic/tasks_cubit.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ThemeProvider())],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                AuthCubit(authRepository: AuthRepositoryImpl())..initialize(),
          ),
          BlocProvider(create: (context) => TasksCubit(TasksRepoImpl())),
          BlocProvider(create: (context) => UserCubit(UserRepoImpl())),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:focusflow/core/dependency_injection.dart';
import 'package:focusflow/presentation/pages/splash_screen/splash_screen.dart';
import 'package:focusflow/core/theme/app_theme.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/app_router.dart';
import 'core/constants/app_routes.dart';
import 'data/models/task_category_model.dart';
import 'data/models/task_model.dart';
import 'presentation/cubit/category_cubit.dart';
import 'presentation/cubit/task_cubit.dart';
import 'presentation/cubit/theme_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(TaskModelAdapter());
  Hive.registerAdapter(CategoryModelAdapter());

  await Hive.openBox<TaskModel>('tasks');
  await Hive.openBox<CategoryModel>('categories');

  init();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider<TaskCubit>(create: (_) => sl<TaskCubit>()..loadTasks()),
        BlocProvider<CategoryCubit>(
          create: (_) => sl<CategoryCubit>()..loadCategories(), // if needed
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        return MaterialApp(
          title: 'FocusFlow',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeMode,
          home: SplashPage(),
          debugShowCheckedModeBanner: false,
          initialRoute: AppRoutes.splash,
          onGenerateRoute: AppRouter.generateRoute,
        );
      },
    );
  }
}

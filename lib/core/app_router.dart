import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../app.dart';
import '../domain/entities/task_category.dart';
import '../presentation/cubit/task_cubit.dart';
import '../presentation/pages/category_screen/category_screen.dart';
import '../presentation/pages/category_screen/task_by_category_page.dart';
import '../presentation/pages/home/home_screen.dart';
import '../presentation/pages/manage_category_screen/manage_category_screen.dart';
import '../presentation/pages/manage_task_screen/add_task_screen.dart';
import '../presentation/pages/splash_screen/splash_screen.dart';
import 'constants/app_routes.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {

      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashPage());

        case AppRoutes.app:
        return MaterialPageRoute(builder: (_) => const App());

      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomePage());

      case AppRoutes.categories:
        return MaterialPageRoute(builder: (_) => const CategoriesPage());

      case AppRoutes.tasksByCategory:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => TasksByCategoryPage(category: args['category']),
        );

      case AppRoutes.addTask:
        final taskCubit = settings.arguments as TaskCubit?;
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: taskCubit!,
            child: const TaskFormPage(),
          ),
        );

      case AppRoutes.addCategory:
        final category = settings.arguments as TaskCategory?;
        return MaterialPageRoute(
          builder: (_) => CategoryFormPage(category: category),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('No route found')),
          ),
        );
    }
  }
}
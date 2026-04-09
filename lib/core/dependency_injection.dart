import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';

import '../data/models/task_category_model.dart';
import '../data/models/task_model.dart';
import '../data/repositories/task_category_repository_impl.dart';
import '../data/repositories/task_repository_impl.dart';
import '../domain/repositories/category_repository.dart';
import '../domain/repositories/task_repository.dart';
import '../domain/usecases/add_task.dart';
import '../domain/usecases/categorytask_servies.dart';
import '../domain/usecases/delete_task.dart';
import '../domain/usecases/edit_task.dart';
import '../domain/usecases/get_task.dart';
import '../presentation/cubit/category_cubit.dart';
import '../presentation/cubit/task_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  final taskBox = Hive.box<TaskModel>('tasks');
  final categoryBox = Hive.box<CategoryModel>('categories');

  // External
  sl.registerLazySingleton<Box<TaskModel>>(() => taskBox);
  sl.registerLazySingleton<Box<CategoryModel>>(() => categoryBox);

  // Repository
  sl.registerLazySingleton<TaskRepository>(() => TaskRepositoryImpl(sl()));
  sl.registerLazySingleton<CategoryRepository>(
    () => CategoryRepositoryImpl(sl()),
  );

  // UseCases
  sl.registerLazySingleton(() => GetTasks(sl()));
  sl.registerLazySingleton(() => AddTask(sl()));
  sl.registerLazySingleton(() => EditTask(sl()));
  sl.registerLazySingleton(() => DeleteTask(sl()));
  sl.registerLazySingleton(() => CategoryTaskService(sl()));

  // Cubit
  sl.registerFactory(
    () => TaskCubit(
      getTasks: sl(),
      addTask: sl(),
      editTask: sl(),
      deleteTask: sl(),
    ),
  );
  sl.registerFactory(() => CategoryCubit(sl(), sl()));
}

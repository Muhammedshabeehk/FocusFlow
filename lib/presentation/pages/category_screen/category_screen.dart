import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/constants/defult_categories.dart';
import '../../cubit/category_cubit.dart';
import '../../cubit/category_state.dart';
import '../../cubit/task_cubit.dart';
import '../../widgets/category/category_grid_item.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Categories")),
      floatingActionButton: FloatingActionButton(
        heroTag: "add_category",
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.addCategory);
        },
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<CategoryCubit, CategoryState>(
        builder: (context, state) {
          if (state is CategoryLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is CategoryErrorState) {
            return Center(child: Text(state.message));
          }

          if (state is CategoryLoadedState) {
            final categories = state.categories;

            if (categories.isEmpty) {
              return const Center(child: Text("No categories found"));
            }

            return GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: categories.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.1,
              ),
              itemBuilder: (context, index) {
                final category = categories[index];

                return CategoryGridItem(
                  category: category,
                  onTap: () {
                    context.read<TaskCubit>().filterByCategoryId(category.id);

                    Navigator.pushNamed(
                      context,
                      AppRoutes.tasksByCategory,
                      arguments: {'category': category},
                    );
                  },
                  onLongPress: () {
                    if (category.id == DefaultCategories.otherId) {
                      // Optional: show info toast/snackbar
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Cannot edit system category "Other"'),
                        ),
                      );
                      return;
                    }
                    Navigator.pushNamed(
                      context,
                      AppRoutes.addCategory,
                      arguments: category,
                    );
                  },
                );
              },
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}

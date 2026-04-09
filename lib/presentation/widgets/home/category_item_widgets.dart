import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_routes.dart';
import '../../cubit/category_cubit.dart';
import '../../cubit/category_state.dart';
import '../../cubit/task_cubit.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryCubit, CategoryState>(
      builder: (context, categoryState) {
        if (categoryState is! CategoryLoadedState) {
          return const SizedBox();
        }

        final categories = categoryState.categories;

        if (categories.isEmpty) {
          return const SizedBox();
        }

        final taskCubit = context.read<TaskCubit>();

        final homeCategories = taskCubit.getHomeCategories(categories);

        if (homeCategories.isEmpty) {
          return const SizedBox();
        }

        return SizedBox(
          height: 90,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: homeCategories.length,
            itemBuilder: (context, index) {
              final category = homeCategories[index];

              return GestureDetector(
                onTap: () {
                  context.read<TaskCubit>().filterByCategoryId(category.id);

                  Navigator.pushNamed(
                    context,
                    AppRoutes.tasksByCategory,
                    arguments: {'category': category},
                  );
                },
                child: _categoryCard(
                  category.name,
                  IconData(category.iconCodePoint, fontFamily: 'MaterialIcons'),
                  Colors.blue,
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _categoryCard(String title, IconData icon, Color color) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 6),
          Text(
            title,
            style: const TextStyle(fontSize: 12, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}

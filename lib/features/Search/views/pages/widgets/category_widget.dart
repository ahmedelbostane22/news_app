import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/home/home_services/home_cubit/home_cubit.dart';

class CategoryWidget extends StatelessWidget {
  const CategoryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();

    return SizedBox(
      height: 60,
      child: ListView.builder(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: cubit.categories.length,
        itemBuilder: (context, index) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.only(right: 8.0, bottom: 8),
              child: Container(
                height: 50,
                width: 100,
                color: Colors.grey.shade200,
                child: Center(
                  child: TextButton(
                    child: Text(cubit.categories[index]),
                    onPressed: () {
                      final category = cubit.categories[index];
                      cubit.getCategoryArticles(category);
                    },
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

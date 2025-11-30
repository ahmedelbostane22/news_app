import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/Core/constans/model/TopheadlineResponsApi_model.dart';
import 'package:news_app/features/Search/views/pages/widgets/category_widget.dart';
import 'package:news_app/features/home/home_services/home_cubit/home_cubit.dart';
import 'package:news_app/features/home/views/widgets/customCarousel_widget.dart';

class CategoryTopheadline extends StatelessWidget {
  const CategoryTopheadline({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      width: double.infinity,
      child: BlocBuilder<HomeCubit, HomeState>(
        buildWhen: (previous, current) =>
            current is TopHeadLinesLoaded ||
            current is TopHeadLinesError ||
            current is TopHeadLinesLoading ||
            current is CategoryNewsLoading ||
            current is CategoryNewsLoaded ||
            current is CategoryNewsError,
            
        builder: (context, state) {
          final cubit = context.read<HomeCubit>();

          if (state is TopHeadLinesLoading && cubit.currentPage == 1) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is TopHeadLinesError && cubit.articles.isEmpty) {
            return Center(child: Text(state.message));
          }

          final items = cubit.articles;
          if (items.isEmpty) {
            return const Center(child: Text('لا توجد أخبار حالياً'));
          }

          if (state is CategoryNewsLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is CategoryNewsError) {
            return Center(child: Text(state.message));
          }

          if (state is CategoryNewsLoaded) {
              items.clear();

            items.addAll(state.articles!);
          }

          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
          
                const CategoryWidget(),

                const SizedBox(height: 10),

                /// الكاروسيل
                Expanded(
                  child: CustomCarouselWidget(articles: items),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/Core/constans/routes/app_routes.dart';
import 'package:news_app/features/Search/views/pages/widgets/category_widget.dart';
import 'package:news_app/features/Search/views/pages/widgets/categoryheadline.dart';
import 'package:news_app/features/home/home_services/home_cubit/home_cubit.dart';
import 'package:news_app/features/home/views/widgets/Recommedtion_widget.dart';
import 'package:news_app/features/home/views/widgets/appDawerwidget.dart';
import 'package:news_app/features/home/views/widgets/customCarousel_widget.dart';
import 'package:news_app/features/home/views/widgets/customappbar_widget.dart';
import 'package:news_app/features/home/views/widgets/titlheadlines.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      final cubit = context.read<HomeCubit>();

      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        cubit.getTopHeadlines(); // pagination ONLY
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final homeCubit = HomeCubit();
        homeCubit.getTopHeadlines();
        homeCubit.getRecommendedArticles();
        return homeCubit;
      },
      child: Scaffold(
        key: _scaffoldKey,
        appBar: AppBar(
          title: const Text('Home', textAlign: TextAlign.center),
          centerTitle: true,
          backgroundColor: Colors.white38,
          leading: CustomAppBarWidget(
            icon: Icons.menu,
            onTap: () {
              _scaffoldKey.currentState?.openDrawer();
            },
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CustomAppBarWidget(
                icon: Icons.search,
                onTap: () {
                  Navigator.of(context).pushNamed(AppRoutes.search);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CustomAppBarWidget(
                icon: Icons.notifications,
                onTap: () {},
              ),
            ),
          ],
        ),

        drawer: AppDawerWidget(),

        body: ListView(
          controller: _scrollController,
          children: [
            /// العنوان
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: TitleHeadlines(title: 'Top Headlines'),
            ),
            
   
            CategoryTopheadline(),

            const SizedBox(height: 10),

            /// الأخبار الموصى بها
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: TitleHeadlines(title: 'Recommended News'),
            ),

            BlocBuilder<HomeCubit, HomeState>(
              buildWhen: (previous, current) =>
                  current is RecommendedNewsLoaded ||
                  current is RecommendedNewsError ||
                  current is RecommendedNewsLoading,
                  // current is CategoryNewsLoading ||
                  // current is CategoryNewsLoaded ||
                  // current is CategoryNewsError,

              builder: (context, state) {
                final cubit = context.read<HomeCubit>();

                if (state is RecommendedNewsLoading &&
                    cubit.recommendedPage == 1) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (state is RecommendedNewsError &&
                    cubit.recommendedArticles.isEmpty) {
                  return Center(child: Text(state.message));
                }

                final items = cubit.recommendedArticles;
                if (items.isEmpty) {
                  return const Center(
                    child: Text('لا توجد أخبار حالياً'),
                  );
                }

                if (state is CategoryNewsLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (state is CategoryNewsError )
                    {
                  return Center(child: Text(state.message));
                }
                

                return Column(
                  children: [
                  //  const CategoryWidget(),
                    const SizedBox(height: 8),
                    RecommendationWidget(articles: items),
                    const SizedBox(height: 8),
                    if (cubit.recommendedHasMore)
                      ElevatedButton(
                        onPressed: cubit.recommendedIsLoading
                            ? null
                            : () {
                                cubit.getRecommendedArticles();
                              },
                        child: cubit.recommendedIsLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text('تحميل المزيد'),
                      )
                    else
                      const Text('لا مزيد من الأخبار'),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}


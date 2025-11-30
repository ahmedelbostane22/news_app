import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/Core/constans/model/TopheadlineResponsApi_model.dart';
import 'package:news_app/Core/constans/routes/app_routes.dart';
import 'package:news_app/features/Search/search_cubit/search_cubit.dart';
import 'package:news_app/features/Search/views/pages/SearchPage.dart';
import 'package:news_app/features/favorites/views/pages/favorites_page.dart';
import 'package:news_app/features/home/home_services/home_cubit/home_cubit.dart';
import 'package:news_app/features/home/views/pages/article_details.dart';
import 'package:news_app/features/home/views/pages/home_page.dart';
// ignore: unused_import
import 'package:news_app/main.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return CupertinoPageRoute(builder: (_) => const HomePage());

      case AppRoutes.search:
        return CupertinoPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => SearchCubit(),
            child: const SearchPage(),
          ),
        );
      case AppRoutes.favorite:
        return CupertinoPageRoute(
          builder: (_) => BlocProvider(
            create: (context) {
              final homeCubit = HomeCubit();
              homeCubit.getFavorites();
              return homeCubit;
            },
            child: const FavoritesPage(),

            
          ),
        );

      case AppRoutes.articleDetails:
        final article = settings.arguments as Article;
        return CupertinoPageRoute(
          builder: (_) => ArticleDetails(article: article),
        );

      default:
        return CupertinoPageRoute(builder: (_) => const HomePage());
    }
  }
}

import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:news_app/Core/constans/LocalData/LocalDataServices_hive.dart';
import 'package:news_app/Core/constans/model/TopheadlineResponsApi_model.dart';
import 'package:news_app/Core/constans/model/Topheadline_model.dart';
import 'package:news_app/Core/constans/themes/app_constans.dart';
import 'package:news_app/features/home/home_services/home_service.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  final HomeService _homeService = HomeService();
  final _localDataServicesHive = LocalDataServicesHive();
  int currentPage = 1;
  final int pageSize = 10;
  bool isLoading = false;
  bool hasMore = true;

  List<Article> articles = [];
  List<Article> favorites = [];

  int recommendedPage = 1;
  bool recommendedHasMore = true;
  bool recommendedIsLoading = false;
  List<Article> recommendedArticles = [];

  final categories = [
    'business',
    'sports',
    'technology',
    'health',
    'science',
    'entertainment',
    'general',
  ];

  Future<void> getTopHeadlines() async {
    if (isLoading || !hasMore) return;
    isLoading = true;
    if (currentPage == 1) {
      emit(TopHeadLinesLoading());
    }
    try {
      final body = TopHeadlineModel(
        category: 'general',
        page: currentPage,
        pageSize: pageSize,
      );
      final result = await _homeService.getHomeData(body);
      if (result.articles!.isEmpty || result.articles == null) {
        hasMore = false;
        return;
      } else {
        articles.addAll(result.articles!);
        currentPage++;
      }
      emit(TopHeadLinesLoaded(result.articles!));
    } catch (e) {
      emit(TopHeadLinesError(message: e.toString()));
    }
    isLoading = false;
  }

  Future<void> getRecommendedArticles() async {
    if (recommendedIsLoading || !recommendedHasMore) return;
    recommendedIsLoading = true;
    emit(RecommendedNewsLoading());

    try {
      final body = TopHeadlineModel(
        category: 'general',
        page: recommendedPage,
        pageSize: 10,
      );
      final result = await _homeService.getHomeData(body);
      if (result.articles!.isEmpty || result.articles == null) {
        recommendedHasMore = false;
        return;
      }

      recommendedArticles.addAll(result.articles!);
      recommendedPage++;
      emit(RecommendedNewsLoaded(recommendedArticles));
    } catch (e) {
      emit(TopHeadLinesError(message: e.toString()));
    } finally {
      recommendedIsLoading = false;
    }
  }

  Future<void> getCategoryArticles(String category) async {
    emit(CategoryNewsLoading());
    try {
      final body = TopHeadlineModel(
        category: category,
        page: currentPage,
        pageSize: 10,
      );
      final result = await _homeService.getHomeData(body);

      if (result.articles == null || result.articles!.isEmpty) return;

      // لو عايز تزود الصفحة للـ pagination
      // currentPage++;

      emit(CategoryNewsLoaded(result.articles!));
    } catch (e) {
      emit(CategoryNewsError(message: e.toString()));
    }
  }


 bool isFavorite(Article article) {
  return favorites.any((e) => e.url == article.url);
}



Future<void> toggleFavorites(Article article) async {
  try {
    if (favorites.isEmpty) {
      favorites = await _localDataServicesHive.getFavoritesData();
    }

    final exists = favorites.any((e) => e.url == article.url); // المقارنة بالـ url

    if (exists) {
      favorites.removeWhere((e) => e.url == article.url);
      debugPrint("🗑️ Article removed from favorites: ${article.title}");
    } else {
      favorites.add(article);
      debugPrint("⭐ Article added to favorites: ${article.title}");
      
    }

    await _localDataServicesHive.setData(favorites);

    emit(FavoritesUpdated(favorites));
    getFavorites();
    isFavorite(article);
 
  } catch (e, s) {
    debugPrint("❌ Error in toggleFavorites: $e");
    debugPrintStack(stackTrace: s);
    emit(FavoritesError(message: e.toString()));
  }
}
Future<void> getFavorites() async {
  try {
    favorites = await _localDataServicesHive.getFavoritesData();
    emit(FavoritesUpdated(favorites));
  } catch (e) {
    emit(FavoritesError(message: e.toString()));
  }
}


//  Future<void> toggleFavorites(Article item) async {
//     try {
//       final list = await _localDataServicesHive.getFavoritesData();

//       final exists = list.any((a) => a.url == item.url);
      

//       List<Article> newList;
//       if (exists) {
//         newList = list.where((a) => a.url != item.url).toList();
//       } else {
//         newList = [...list, item];
//       }

//       await _localDataServicesHive.setData(newList);

//       favorites = newList; // لتحديث قائمة Favorites في Cubit
//       emit(FavoritesUpdated(favorites));
//     } catch (e) {
//       emit(FavoritesError(message: e.toString()));
//     }
//   }



 
}

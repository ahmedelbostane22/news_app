part of 'home_cubit.dart';

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

final class HomeInitial extends HomeState {}
final class TopHeadLinesLoading extends HomeState {}
final class TopHeadLinesLoaded extends HomeState {
  final List<Article>? articles;
  const TopHeadLinesLoaded(this.articles);
}
final class TopHeadLinesError extends HomeState {
  final String message;
  const TopHeadLinesError({required this.message});
}




final class RecommendedNewsLoading extends HomeState {
  
}

final class RecommendedNewsLoaded extends HomeState {
  final List<Article>? articles;
  const RecommendedNewsLoaded(this.articles);
}

final class RecommendedNewsError extends HomeState {
  final String message;
  const RecommendedNewsError({required this.message});
}



final class CategoryNewsLoading extends HomeState {}
final class CategoryNewsLoaded extends HomeState {
  final List<Article>? articles;
  const CategoryNewsLoaded(this.articles);
}
final class CategoryNewsError extends HomeState {
  final String message;
  const CategoryNewsError({required this.message});
}



final class FavoritesLoading extends HomeState {}
final class FavoritesUpdated extends HomeState  {
  final List<Article> favorites;

  const FavoritesUpdated(this.favorites);

  @override
  List<Object> get props => [favorites];
}
final class FavoritesError extends HomeState {
  final String message;
  const FavoritesError({required this.message});
}

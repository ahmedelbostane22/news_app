import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/Core/constans/model/TopheadlineResponsApi_model.dart';
import 'package:news_app/Core/constans/routes/app_routes.dart';
import 'package:news_app/features/home/home_services/home_cubit/home_cubit.dart';
import 'package:news_app/features/home/views/pages/article_details.dart';

class RecommendationWidget extends StatelessWidget {
  final List<Article> articles;

  const RecommendationWidget({super.key, required this.articles});

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<HomeCubit>();
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: articles.length,
      itemBuilder: (context, index) {
        final item = articles[index];

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.15),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: InkWell(
              onTap: () {
                Navigator.of(
                  context,
                ).pushNamed(AppRoutes.articleDetails, arguments: item);
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ----------- IMAGE -----------
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(18),
                        ),
                        child: CachedNetworkImage(
                          imageUrl: item.urlToImage ?? "",
                          fit: BoxFit.cover,
                          height: 190,
                          width: double.infinity,
                          errorWidget: (_, __, ___) => Container(
                            height: 190,
                            color: Colors.black12,
                            child: const Icon(Icons.broken_image, size: 30),
                          ),
                        ),
                      ),

                      // زرار الـ Favorite فوق الصورة
                      Positioned(
                        top: 4,
                        left: 4,
                        child: BlocBuilder<HomeCubit, HomeState>(
                          buildWhen: (previous, current) =>
                              current is FavoritesUpdated ||
                              current is FavoritesError ||
                              current is FavoritesLoading,
                          builder: (context, state) {
                            final cubit = context.watch<HomeCubit>();
                            final isFav = cubit.isFavorite(item);

                            if (state is FavoritesLoading) {
                              return const SizedBox(
                                height: 28,
                                width: 28,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              );
                            }

                            if (state is FavoritesError) {
                              return Text(state.message);
                            }
                         
                            return InkWell(
                              onTap: () {
                              
                                cubit.toggleFavorites(item);
                                cubit.getFavorites();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    duration: const Duration(seconds: 2),
                                    content: Text(
                                      isFav
                                          ? "Removed from favorites"
                                          : "Added to favorites",
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                );
                              },
                              child: DecoratedBox(
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(6),
                                  child: Icon(
                                    isFav
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: isFav ? Colors.red : Colors.black54,
                                    size: 20,
                                  ),
                                ),
                              ),
                            );
                          },
                            
                        ),
                      ),
                    ],
                  ),
                  // ----------- CONTENT -----------
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 🔹 Source + Date
                        Row(
                          children: [
                            Text(
                              item.source?.name ?? "Unknown",
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.black54,
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Icon(
                              Icons.verified,
                              size: 14,
                              color: Colors.blueAccent,
                            ),
                            const Spacer(),
                            Text(
                              item.publishedAt?.substring(0, 10) ?? "",
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        // 🔹 Title
                        Text(
                          item.title ?? "",
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 17,
                            height: 1.3,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),

                        const SizedBox(height: 12),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

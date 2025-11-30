import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/Core/constans/routes/app_routes.dart';
import 'package:news_app/features/Search/search_cubit/search_cubit.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final searchcubit = BlocProvider.of<SearchCubit>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Search"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // مربع البحث
            TextFormField(
              controller: _searchController,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: "Search...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey.shade100,
                suffixIcon: TextButton(
                  child: const Text(
                    "search",
                    style: TextStyle(color: Colors.blueAccent),
                  ),
                  onPressed: () async {
                    await searchcubit.search(_searchController.text);
                  },
                ),
              ),
              onFieldSubmitted: (value) {
                // هنا تقدر تضيف منطق البحث
                debugPrint("Searching for: $value");
              },
            ),
            const SizedBox(height: 20),

            // نتائج البحث (مثال)
            Expanded(
              child: BlocBuilder<SearchCubit, SearchState>(
                bloc: searchcubit,
                buildWhen: (previous, current) =>
                    current is SearchLoaded ||
                    current is SearchError ||
                    current is SearchLoading,
                builder: (context, state) {
                  if (state is SearchLoading) {
                    
                    return const Center(child: CircularProgressIndicator());
                    
                  } else if (state is SearchError) {
                    return Center(child: Text(state.message));
                  } else if (state is SearchLoaded) {

                    final articles = state.articles;
                    if (articles.isEmpty) {
                      return const Center(child: Text('No results found.'));
                    }
                    return ListView.builder(
                      itemCount: articles.length, // عدد النتائج (مثال)
                      itemBuilder: (context, index) {
                        final article = articles[index];
                        return Row(
                          children: [
                            Expanded(
                              child: Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          Navigator.of(context).pushNamed(
                                            AppRoutes.articleDetails,
                                            arguments: article,
                                          );
                                        },
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(8),
                                          child: CachedNetworkImage(
                                            imageUrl:
                                                article.urlToImage ??
                                                'https://via.placeholder.com/300x200',
                                            width: double.infinity,
                                            height: 200,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        article.title ?? '',
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        article.description ?? '',
                                        style: const TextStyle(fontSize: 16),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  }
                  return Container();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

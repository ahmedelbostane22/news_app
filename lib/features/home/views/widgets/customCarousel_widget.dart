import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:news_app/Core/constans/model/TopheadlineResponsApi_model.dart';
import 'package:news_app/Core/constans/routes/app_routes.dart';

class CustomCarouselWidget extends StatefulWidget {
  final List<Article> articles;
  const CustomCarouselWidget({super.key, required this.articles});

  @override
  State<CustomCarouselWidget> createState() => _CustomCarouselWidgetState();
}

class _CustomCarouselWidgetState extends State<CustomCarouselWidget> {
  final CarouselSliderController _controller = CarouselSliderController();
  int _current = 0;

  final imgList = [
    {
      'image':
          "https://www.stateplaza.com/resourcefiles/mainimages/the-white-house-at-washington-top.jpg",
      'title': 'New York City: Breaking News Update',
    },
    {
      'image':
          'https://images.pexels.com/photos/2599244/pexels-photo-2599244.jpeg',
      'title': 'US Economy Shows Strong Growth in Q4',
    },
    {
      'image':
          'https://images.pexels.com/photos/356844/pexels-photo-356844.jpeg',
      'title': 'White House Announces New Policy Changes',
    },
    {
      'image':
          'https://images.pexels.com/photos/356830/pexels-photo-356830.jpeg',
      'title': 'Tech Stocks Surge in US Markets Today',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final articles = widget.articles;

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: CarouselSlider(
              items: articles.map((item) {
                return InkWell(
                  onTap: () {
                    Navigator.of(context).pushNamed(
                      AppRoutes.articleDetails,
                      arguments: item,
                    );
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        CachedNetworkImage(
                          imageUrl:
                              item.urlToImage ??
                              'https://via.placeholder.com/300x200',
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                  
                        Positioned(
                          top: 10,
                          left: 10,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.blue.shade200,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              item.source?.name ?? "Unknown",
                              style: const TextStyle(
                                color: Colors.black87,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                  
                        // العنوان
                        Positioned(
                          bottom: 10,
                          left: 10,
                          right: 10,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            color: Colors.black54,
                  
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          item.source?.name ?? "Unknown",
                                          style: const TextStyle(
                                            color: Colors.white70,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        const SizedBox(width: 4),
                                        const Icon(
                                          Icons.verified,
                                          size: 14,
                                          color: Colors.blueAccent,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        '• ${item.publishedAt?.substring(0, 10) ?? ""}',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                  
                                const SizedBox(height: 5),
                                SizedBox(height: 5),
                                Text(
                                  item.title ?? "Unknown",
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    color: Colors.white70,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
              carouselController: _controller,
              options: CarouselOptions(
                autoPlayInterval: const Duration(seconds: 8),
                autoPlay: true,
                enlargeCenterPage: true,
                aspectRatio: 2.0,
                onPageChanged: (index, reason) {
                  setState(() {
                    _current = index;
                  });
                },
              ),
            ),
          ),

          // المؤشرات
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: imgList.asMap().entries.map((entry) {
              return GestureDetector(
                onTap: () => _controller.animateToPage(entry.key),
                child: Container(
                  width: 12.0,
                  height: 12.0,
                  margin: const EdgeInsets.symmetric(
                    vertical: 8.0,
                    horizontal: 4.0,
                  ),
                  // decoration: BoxDecoration(
                  //   shape: BoxShape.circle,
                  //   color: Colors.blue.shade200.withOpacity(
                  //     _current == entry.key ? 0.9 : 0.4,
                  //   ),
                  // ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

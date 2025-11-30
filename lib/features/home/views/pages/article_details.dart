import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app/Core/constans/model/TopheadlineResponsApi_model.dart';

class ArticleDetails extends StatelessWidget {
  final Article article;

  const ArticleDetails({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(20),
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
            
          ),
        ),
        actions: [ 
          DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
        ),
        child: IconButton(
          iconSize: 30,
          onPressed: () {},
          icon: const Icon(Icons.bookmark, color: Colors.black54),
        )
        
      ),
      SizedBox(width: 10),
        DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
        ),

        child: IconButton(
          iconSize: 30,
          onPressed: () {},
          icon: const Icon(Icons.share, color: Colors.black54),
        )
        
      ),
      
      
      
      
      ],
      ),

      body: Stack(
        children: [
          CachedNetworkImage(
            imageUrl: article.urlToImage ?? '',
            fit: BoxFit.cover,
            width: double.infinity,
            height: size.height * 0.50,
            placeholder: (context, url) =>
                const Center(child: CircularProgressIndicator()),
            errorWidget: (context, url, error) =>
                const Icon(Icons.broken_image, size: 50, color: Colors.white),
          ),
    //       Positioned(
    //   top: 35,
    //   right: 20,
    //   child: DecoratedBox(
    //     decoration: BoxDecoration(
    //       color: Colors.grey.shade200,
    //       borderRadius: BorderRadius.circular(20),
    //     ),
    //     child: IconButton(
    //       iconSize: 30,
    //       onPressed: () {},
    //       icon: const Icon(Icons.bookmark, color: Colors.grey),
    //     )
        
    //   ),
    // ),
    
  



          SingleChildScrollView(
            
            child: Padding(
              padding: EdgeInsets.only(
                top: size.height * 0.25,
                left: 20,
                right: 20,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // المصدر
                  Container(
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 47, 99, 188),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.all(8),
                    child: Text(
                      article.source?.name ?? '',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                

                  

                  // العنوان
                  Text(
                    article.title ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // التاريخ
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      article.publishedAt?.substring(0, 10) ?? "",
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // الكريف الأبيض تحت
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: size.height * 0.55,
              width: double.infinity,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                color: Colors.white,
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // الكاتب
                if (article.author != null && article.author!.isNotEmpty)
  Row(
    children: [
      CircleAvatar(
        radius: 20,
        backgroundImage: article.urlToImage != null && article.urlToImage!.isNotEmpty
            ? CachedNetworkImageProvider(article.urlToImage!)
            : const AssetImage('assets/images/default_avatar.png') as ImageProvider,
      ),
      const SizedBox(width: 8),
      Text(
        "By ${article.author}",
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
      ),
    ],
  ),

                      const SizedBox(height: 20),

                      // الوصف
                      Text(
                        article.description ?? '',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          height: 1.5,
                          color: Colors.black87,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

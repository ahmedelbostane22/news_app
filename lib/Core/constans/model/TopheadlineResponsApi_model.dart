class TopHeadlinesApiResponse {
  final String status;
  final int totalResults;
  final List<Article>? articles;

  const TopHeadlinesApiResponse({
    required this.status,
    required this.totalResults,
    this.articles,
  });

  Map<String, dynamic> toMap() {
    return {
      'status': status,
      'totalResults': totalResults,
      'articles': articles?.map((x) => x.toMap()).toList(),
    };
  }

  factory TopHeadlinesApiResponse.fromMap(Map<dynamic, dynamic> map) {
    return TopHeadlinesApiResponse(
      status: map['status'] ?? '',
      totalResults: (map['totalResults'] ?? 0) as int,
      articles: map['articles'] != null
          ? List<Article>.from(
              (map['articles'] as List).map(
                (x) => Article.fromMap(Map<String, dynamic>.from(x)),
              ),
            )
          : null,
    );
  }
}

class Article {
  final Source? source;
  final String? author;
  final String? title;
  final String? description;
  final String? url;
  final String? urlToImage;
  final String? publishedAt;
  final String? content;

  const Article({
    this.source,
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });

  Map<String, dynamic> toMap() {
    return {
      if (source != null) 'source': source!.toMap(),
      if (author != null) 'author': author,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (url != null) 'url': url,
      if (urlToImage != null) 'urlToImage': urlToImage,
      if (publishedAt != null) 'publishedAt': publishedAt,
      if (content != null) 'content': content,
    };
  }

  factory Article.fromMap(Map<dynamic, dynamic> map) {
    return Article(
      source: map['source'] != null
          ? Source.fromMap(Map<String, dynamic>.from(map['source']))
          : null,
      author: map['author'],
      title: map['title'],
      description: map['description'],
      url: map['url'],
      urlToImage: map['urlToImage'],
      publishedAt: map['publishedAt'],
      content: map['content'],
    );
  }
}

class Source {
  final String? id;
  final String? name;

  const Source({this.id, this.name});

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    };
  }

  factory Source.fromMap(Map<dynamic, dynamic> map) {
    return Source(
      id: map['id'],
      name: map['name'],
    );
  }
}

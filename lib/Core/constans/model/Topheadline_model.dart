class TopHeadlineModel {
  final String? country;
  final String? category;
  final String? sources;
  final String? q;
  final int? pageSize;
  final int? page;

  const TopHeadlineModel({
    this.country = 'us',
    this.category,
    this.sources,
    this.q,
    this.pageSize,
    this.page,
  });

  /// تحويل إلى Map (للاستخدام مع API)
  Map<String, dynamic> toMap() {
    return {
      if (country != null) 'country': country,
      if (category != null) 'category': category,
      if (sources != null) 'sources': sources,
      if (q != null) 'q': q,
      if (pageSize != null) 'pageSize': pageSize,
      if (page != null) 'page': page,
    };
  }

  /// إنشاء من Map (للاستخدام مع JSON)
  factory TopHeadlineModel.fromMap(Map<String, dynamic> map) {
    return TopHeadlineModel(
      country: map['country'] ?? 'us',
      category: map['category'],
      sources: map['sources'],
      q: map['q'],
      pageSize: map['pageSize'] is int ? map['pageSize'] : int.tryParse('${map['pageSize']}'),
      page: map['page'] is int ? map['page'] : int.tryParse('${map['page']}'),
    );
  }

  /// نسخة محسّنة للـ pagination
  TopHeadlineModel copyWith({
    String? country,
    String? category,
    String? sources,
    String? q,
    int? pageSize,
    int? page,
  }) {
    return TopHeadlineModel(
      country: country ?? this.country,
      category: category ?? this.category,
      sources: sources ?? this.sources,
      q: q ?? this.q,
      pageSize: pageSize ?? this.pageSize,
      page: page ?? this.page,
    );
  }
}
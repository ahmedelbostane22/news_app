class SearchModel {
  final String? q;
  final String?searchIn;
  final int? pageSize;
  final int? page;

  SearchModel({
   required this.q,
    this.searchIn='title',
    this.pageSize=10,
    this.page=1,
  });

//toMap
  Map<String, dynamic>  toMap() {
   final result = <String, dynamic>{};
   if (q != null) {
     result.addAll({'q': q});
   }
   if (searchIn != null) {
     result.addAll({'searchIn': searchIn});
   }
   if (pageSize != null) {
     result.addAll({'pageSize': pageSize});
   }
   if (page != null) {
     result.addAll({'page': page});
   }
   return result;
  }
  //fromMap
  factory SearchModel.fromMap(Map<String, dynamic> map) {
    return SearchModel(
      q: map['q'],
      searchIn: map['searchIn'],
      pageSize: map['pageSize'],
      page: map['page'],
    );
  }


}

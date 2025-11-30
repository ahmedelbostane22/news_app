import 'package:dio/dio.dart';
import 'package:news_app/Core/constans/model/TopheadlineResponsApi_model.dart';
import 'package:news_app/Core/constans/themes/app_constans.dart';
import 'package:news_app/features/Search/models/search_model.dart';

class SearchService {
  final dio = Dio();
  Future<TopHeadlinesApiResponse> search(SearchModel body) async {
    try {
      dio.options.baseUrl = AppConstants.baseUrl;
      final headers = {'Authorization': AppConstants.apiKey};

      final response = await dio.get(
        AppConstants.everything,
        queryParameters: body.toMap(),
        options: Options(headers: headers),
      );
      if(response.statusCode ==200){
        return TopHeadlinesApiResponse.fromMap(response.data);
      }else{
        throw Exception(response.statusMessage);
      }
    } catch (e) {
      rethrow;
    }
  }
}

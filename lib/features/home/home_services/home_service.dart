import 'package:dio/dio.dart';
import 'package:news_app/Core/constans/model/TopheadlineResponsApi_model.dart';
import 'package:news_app/Core/constans/model/Topheadline_model.dart';
import 'package:news_app/Core/constans/themes/app_constans.dart';
import 'package:news_app/features/home/home_services/home_cubit/home_cubit.dart';

class HomeService {
  final dio = Dio();
  final AppConstants appConstants = AppConstants();

  Future<TopHeadlinesApiResponse> getHomeData(TopHeadlineModel body) async {
    try {
      dio.options.baseUrl = AppConstants.baseUrl;
      final headers = {'Authorization': AppConstants.apiKey};
      final response = await dio.get(
        AppConstants.topHeadlines,
        queryParameters: body.toMap(),
        options: Options(headers: headers),
      );
      if (response.statusCode == 200) {
        return TopHeadlinesApiResponse.fromMap(response.data);
      } else {
        throw Exception(response.statusMessage);
      }
    } catch (e) {
      rethrow;
    }
  }
  
}

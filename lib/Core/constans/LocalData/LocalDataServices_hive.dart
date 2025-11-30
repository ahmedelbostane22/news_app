import 'package:hive/hive.dart';
import 'package:news_app/Core/constans/model/TopheadlineResponsApi_model.dart';
import 'package:news_app/Core/constans/themes/app_constans.dart';

class LocalDataServicesHive {
  Future<void> setData(List<Article> article) async {
    final box = await Hive.openBox(AppConstants.localData);
    List<Map<String, dynamic>> item = article
        .map((article) => article.toMap())
        .toList();
    await box.put(AppConstants.localData, item);
  }

Future<List<Article>> getFavoritesData() async {
  final box = await Hive.openBox(AppConstants.localData);
  final data = box.get(AppConstants.localData) ?? [];


  final List list = data as List;
  return list.map((e) => Article.fromMap(Map<String, dynamic>.from(e))).toList();
}



  Future<void> deleteData(String key) async {
    final box = await Hive.openBox(AppConstants.localData);
    await box.delete(key);
  }
}

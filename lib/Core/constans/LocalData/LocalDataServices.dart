import "package:shared_preferences/shared_preferences.dart";
class LocalDataServices {
  Future <void>setData(String key , String value)async{
   final pref = await SharedPreferences.getInstance();
    await pref.setString(key, value);
  }
  Future<String?> getData(String key)async{
    final pref = await SharedPreferences.getInstance();
    return pref.getString(key);
  }

Future<void>SetStringList(String key , List<String> value)async{
  final pref = await SharedPreferences.getInstance();
  await pref.setStringList(key, value);
}



}
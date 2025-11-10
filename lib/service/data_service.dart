import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DataService {
  late Dio dio;
  DataService(){
    BaseOptions(
      baseUrl:'https://api.escuelajs.co/api/v1/auth/profile',
      );
   dio.interceptors.add(InterceptorsWrapper(
    onRequest: (options, handler) async{
      final prefs=await SharedPreferences.getInstance();
      final token=prefs.getString('');
    },
   ))
  }
}
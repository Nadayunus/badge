import 'package:dio/dio.dart';
import 'package:project_3_file/model/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserService {
  late Dio dio;
  UserService(){
    BaseOptions(
      baseUrl: 'https://api.escuelajs.co/api/v1/auth/',
      headers: {
        'Content-Type':'application/json'
      }
    );
    Future<UserModel> login(String email,String password)async{
      try{
        final prefs=await SharedPreferences.getInstance();
        prefs.setString('access_token',)
        final response=await dio.post('/login',data: {'email':email,'password':password});
        return UserModel.fromJson(response.data);
      }catch(e){
        throw Exception('Failed to login');
      }
    }
   
  }
}
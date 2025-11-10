import 'package:json_annotation/json_annotation.dart';
class UserModel {
  String email;
  String password;
  int? id;
  String? token;
  UserModel({required this.email,required this.password,this.id,this.token});
 factory UserModel.fromJson(Map<String ,dynamic> json){
  return UserModel(
    email: json['email'], 
    password: json['password']);
 }
 Map<String,dynamic> toJson(){
  return {
    'email':email,
    'password':password,
  };
 }
 
}
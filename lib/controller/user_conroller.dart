import 'package:flutter/material.dart';
import 'package:project_3_file/model/user_model.dart';

class UserConroller extends ChangeNotifier{
  List<UserModel> user=[];
 Future<void> loginUser(String email,String password)async{
  try{
      user.add(UserModel(email: email, password: password));
      notifyListeners();
  }catch(e){
    throw Exception('Failed to login :$e');
  }
 }
}
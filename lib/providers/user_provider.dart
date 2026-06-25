import 'package:flutter/material.dart';
import 'package:postapitask/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class  UserProvider with ChangeNotifier{
  String? _token;
  String? get token=>_token;
  /*saveUser start here*/
  Future<bool> saveUser(UserModel user) async {
    final SharedPreferences sp = await SharedPreferences.getInstance();
    if(user.token!=null &&user.token!.isNotEmpty) {
     await sp.setString("token", user.token!);
     _token =user.token;
    }
    notifyListeners();
    return true;

  }
  /*saveUser end here*/
/*getUser start here*/
Future<UserModel> getUser() async {
  final SharedPreferences sp = await SharedPreferences.getInstance();
  final String? token = sp.getString("token");
  _token = token;
  return UserModel(
    token:  token,
  );
}
/*getUser end here*/
/*removeToken start here*/
Future<bool> removeToken() async {
  final SharedPreferences sp= await SharedPreferences.getInstance();
  await sp.remove("token");
  _token=null;
  notifyListeners();
  return true;

}
/*removeToken end here*/

}
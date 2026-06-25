import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:postapitask/models/user_model.dart';
import 'package:postapitask/providers/user_provider.dart';
import 'package:postapitask/services/api_service.dart';
import 'package:postapitask/utils/app_colors.dart';
import 'package:postapitask/utils/routes_name.dart';
import 'package:provider/provider.dart';

import '../utils/utils.dart';

class LoginProvider with ChangeNotifier{
final emailController = TextEditingController();
final passwordController  = TextEditingController();
final emailFocus= FocusNode();
final passwordFocus = FocusNode();
bool _isPasswordHidden= true;
final GlobalKey<FormState> formKey = GlobalKey<FormState>();
bool get isPasswordHidden=> _isPasswordHidden;
/*togglePassword start here*/
void togglePassword(){
  _isPasswordHidden = !_isPasswordHidden;
  notifyListeners();
}
/*togglePassword end here*/
  /*validateEmail start here*/
  String? validateEmail(String? value){
    if(value==null || value.isEmpty){
      return "Email is required";
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$')
        .hasMatch(value)) {
      return "Enter valid email";
    }
    return null;
  }
  /*validateEmail end here*/
  /*validatePassword start here*/
  String? validatePassword(String? value){
    if(value==null|| value.isEmpty){
      return "Password is required";
    }
    if(value.length<6){
      return "Password must be 6 characters";
    }
    return null;
  }
  /*validatePassword end here*/
  bool _isLoading= false;
  bool get isLoading=> _isLoading;
  /*setLoading start here*/
  void setLoading(bool value){
    _isLoading = value;
    notifyListeners();
  }
  /*setLoading end here*/
   ApiService apiService = ApiService();
  /*login start here*/
  Future<void> login(BuildContext context) async {
    final userProvider = Provider.of<UserProvider>(context,listen: false);
    if(_isLoading) return;
    if(!formKey.currentState!.validate()){
      return ;
    }
    setLoading(true);
    try{
final Map<String,dynamic> data={
  "email":emailController.text.trim(),
  "password":passwordController.text.trim(),
};
final Map<String,dynamic> response=await apiService.loginUser(data);
print(response);
setLoading(false);
print(response["token"]);

if(response["token"]!=null && response["token"].toString().isNotEmpty){
//  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(response["message"])));
//Utils.toastMessage(context,response["message"],backgroundColor: Colors.purple,textColor: Colors.white,gravity: ToastGravity.BOTTOM);
//SaveToken

await userProvider.saveUser(UserModel(token: response["token"].toString()),);
Utils.snackBar(response['message'], context);
Navigator.pushNamedAndRemoveUntil(context, RoutesName.home, (route) => false);
emailController.clear();
passwordController.clear();

}
else{
  //ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(response["message"])));
  //Utils.toastMessage(context,response["message"],backgroundColor: Colors.red,textColor: AppColors.blackColor,gravity: ToastGravity.TOP);
  Utils.flushBarErrorMessage(response["message"], context);
}
    }
      catch(e){
debugPrint(e.toString());
      }
      finally{
      setLoading(false);
      }
  }
  /*login end here*/
@override
  void dispose() {
    // TODO: implement dispose
  emailController.dispose();
  passwordController.dispose();
  emailFocus.dispose();
  passwordFocus.dispose();
    super.dispose();

  }
}
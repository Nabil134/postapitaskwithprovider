import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:postapitask/providers/user_provider.dart';
import 'package:postapitask/utils/routes_name.dart';

import '../models/user_model.dart';

class SplashService{
Future<UserModel> getUserData()=>UserProvider().getUser();
/*checkAuthentication start here*/
void checkAuthentication(BuildContext context){
Future.delayed(Duration(seconds: 3),
    (){
  getUserData().then((value){
    UserProvider().saveUser(value);
    if(value.token==null || value.token==""){
Navigator.pushNamed(context, RoutesName.login);
    }
    else{
      Navigator.pushNamed(context, RoutesName.home);
    }
  }).onError((error, stackTrace){
    if(kDebugMode){
print(error.toString(),);
    }
  });
    }
);
}
/*checkAuthentication end here*/
}
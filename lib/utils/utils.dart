import 'package:another_flushbar/flushbar.dart';
import 'package:another_flushbar/flushbar_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class Utils{
  /*fieldFocusChange start here*/
  static void fieldFocusChange(BuildContext context,FocusNode currentFocus,FocusNode? nextFocus){
currentFocus.unfocus();
if(nextFocus!=null){
  FocusScope.of(context).requestFocus(nextFocus);
}

  }
  /*fieldFocusChange end here*/
/*snackBar start here*/
static snackBar(String message,BuildContext context){
  return ScaffoldMessenger.of(context)..hideCurrentSnackBar()..showSnackBar(SnackBar(
    backgroundColor: Colors.red,
    content: Text(message),),);
}
/*snackBar end here*/
/*toastMessage start here*/
static toastMessage(BuildContext context,String message,{
  Color backgroundColor=Colors.black,
  Color textColor=Colors.white,
  ToastGravity gravity = ToastGravity.BOTTOM,
  }){
  FToast fToast=FToast();
  fToast.init(context);
  fToast.showToast(
    gravity: gravity,
    child: Container(
    padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 10),
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(message,style: TextStyle(color: textColor),),
  ),);
}
/*toastMessage end here*/
/*flushBarErrorMessage start here*/
static void flushBarErrorMessage(String message,BuildContext context,{Color backgroundColor=Colors.red,IconData icon=Icons.error,
  FlushbarPosition position=FlushbarPosition.TOP
}){
  showFlushbar(context: context, flushbar: Flushbar(
    forwardAnimationCurve: Curves.decelerate,
    margin: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
    padding: const EdgeInsets.all(15),
    message: message,
    duration: const Duration(seconds: 3),
    borderRadius: BorderRadius.circular(8),
    flushbarPosition: position,
    backgroundColor:backgroundColor ,
    reverseAnimationCurve: Curves.easeInOut,
    positionOffset: 20,
    icon: Icon(icon,size: 20,color: Colors.white,),
  )..show(context), );

}
/*flushBarErrorMessage end here*/
}
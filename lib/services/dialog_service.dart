import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:postapitask/utils/app_colors.dart';

class DialogService{
  /*showDialogLogOut start here*/
  static Future<bool> showDialogLogOut(BuildContext context) async {
    return await showDialog(context: context, builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 12,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Logout",style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),),
              SizedBox(height: 15,),
              Text("Are you sure want to logout?",textAlign: TextAlign.center,),
              SizedBox(height: 25,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                          side: BorderSide(color: AppColors.primaryColor),
                        ),
                      ),
                      onPressed: ()=>Navigator.pop(context,false), child: const Text("Cancel"),),
                  ),
                  SizedBox(width: 12,),
                  Expanded(child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.redColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed:()=> Navigator.pop(context,true), child: const Text("Logout"),)),
                ],
              ),
            ],
          ),
        ),
      );
    },)??false;

  }
/*showDialogLogOut end here*/
}
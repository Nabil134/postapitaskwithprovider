import 'package:flutter/material.dart';
import 'package:postapitask/components/custom_textfield.dart';
import 'package:postapitask/providers/login_provider.dart';
import 'package:postapitask/utils/app_colors.dart';
import 'package:postapitask/utils/app_string.dart';
import 'package:provider/provider.dart';

import '../utils/utils.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final loginProvider = context.watch<LoginProvider>();
    return Scaffold(
      /*bottomNavigationBar start here*/
      bottomNavigationBar: InkWell(
        onTap: (){
          loginProvider.login(context);
        },
        child: Container(
height: 75,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.primaryColor,
          ),
          child: Center(
            child: loginProvider.isLoading?CircularProgressIndicator():Text(AppString.login,
              style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 17,
              color: AppColors.whiteColor,
            ),),
          ),
        ),
      ),
      /*bottomNavigationBar end here*/
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 14,vertical: 14),
            child: Form(
              key: loginProvider.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                /*first portion start here*/
                Align(
                  alignment: Alignment.center,
                  child: Text(AppString.welcome,style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 28,
                    color: Color(0xFF1D1E20),
                  ),),
                ),
                /*first portion end here*/
                /*second portion start here*/
                Align(
                  alignment: Alignment.center,
                  child: Text(AppString.pleaseEnterYourDataToContinue,style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 15,
                    color: Color(0xFF8F959E),
                  ),),
                ),
                /*second portion end here*/
                SizedBox(height: 100,),
                /*third portion start here*/
                Text(AppString.email,style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 13,
                  color: AppColors.greyColor,
                ),),
                /*third portion end here*/
                /*four portion start here*/
               CustomTextField(
                 textInputAction: TextInputAction.next,
focusNode: loginProvider.emailFocus,
                 validator: loginProvider.validateEmail,
                 controller: loginProvider.emailController,
                 hintText: AppString.email,
                 keyboardType: TextInputType.emailAddress,
                 onFieldSubmitted: (_){
  Utils.fieldFocusChange(context,loginProvider.emailFocus, loginProvider.passwordFocus);
                 },
               ),
                /*four portion end here*/
                  const SizedBox(height: 20,),
                /*five portion start here*/
          Text(AppString.password,style: TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 13,
          color: AppColors.greyColor,
    ),),
    /*five portion end here*/
                  /*six portion start here*/
                  CustomTextField(
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) {
                      Utils.fieldFocusChange(context, loginProvider.passwordFocus, null);
                      loginProvider.login(context);
                    },
                    focusNode: loginProvider.passwordFocus,
                    validator: loginProvider.validatePassword,
                    controller: loginProvider.passwordController,
                    hintText: AppString.password,
                    keyboardType: TextInputType.visiblePassword,
                    obscureText: loginProvider.isPasswordHidden,
                  suffixIcon: loginProvider.isPasswordHidden?Icons.visibility:Icons.visibility_off,
                    onSuffixIconTap: (){
loginProvider.togglePassword();
                    },
                  ),
                  /*four portion end here*/
                  const SizedBox(height: 20,),
                  /*five portion start here*/
                  Align(
                    alignment: Alignment.topRight,
                    child: Text(AppString.forgetPassword,style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 15,
                      color: AppColors.redColor,
                    ),),
                  ),
                  /*five portion end here*/
              ],),
            ),
          ),
        ),
      ),
    );
  }
}

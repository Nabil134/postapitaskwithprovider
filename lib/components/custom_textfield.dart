import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

class CustomTextField extends StatelessWidget {
   CustomTextField({super.key,required this.hintText,this.validator,this.keyboardType,this.controller,
      this.obscureText = false,
     this.onSuffixIconTap,
     this.suffixIcon,
     this.focusNode,
     this.onFieldSubmitted,
     this.textInputAction,

   });
  final String hintText;
final String? Function(String?)? validator;
 final  TextInputType? keyboardType;
   final  TextEditingController? controller;
   final bool obscureText;
  final void Function()? onSuffixIconTap;
  final IconData? suffixIcon;
   final FocusNode? focusNode;
   void Function(String)? onFieldSubmitted;
   TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context) {
    return  TextFormField(
      textInputAction:textInputAction ,
onFieldSubmitted:onFieldSubmitted ,
      focusNode: focusNode,
      obscureText:obscureText ,
      controller:controller ,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 15,
          color: AppColors.blackColor,
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: Color(0xFFE7E8EA),
          ),
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: Color(0xFFE7E8EA),
          ),
        ),
        suffixIcon: suffixIcon!=null? InkWell(
          onTap: onSuffixIconTap,
          child: Icon(suffixIcon),
        ):null,
      ),
    );
  }
}

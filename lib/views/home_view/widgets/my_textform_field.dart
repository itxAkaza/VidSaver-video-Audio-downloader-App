
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vidsaver/controller/home/home_controller.dart';

import '../../../res/Color/app_colors.dart';

class MyTextformField extends StatelessWidget {
  final String hintText;
  final TextEditingController Controller;
  final FocusNode? focusNode;
  final IconData? PreIcon; // Changed from FontAwesomeIconData to IconData
  final bool obscure;
  final Function(String)? onSubmission;
  final Key? fieldKey;
  final FormFieldValidator<String> ?validator;
  final double height;
  final double width;


   MyTextformField({super.key,
    required this.PreIcon,
    required this.hintText,
    required this.Controller,
    this.obscure = false,
    this.fieldKey,
    this.onSubmission,
    this.validator,
    this.focusNode,
    this.height=70,
    this.width=300
  });

  final homeController=Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {

    return ClipRRect(
      borderRadius:BorderRadius.only(topLeft: Radius.circular(20),topRight:Radius.circular(20) ),
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: Colors.white
        ),
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Center(
          child: TextFormField(
            controller: Controller,
            obscureText: obscure,

            focusNode: focusNode,
            key: fieldKey,

            validator: validator,
            onFieldSubmitted: onSubmission,
            onTapOutside: (_)=>FocusManager.instance.primaryFocus?.unfocus(),

            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: GoogleFonts.jost(
                textStyle:  TextStyle(
                  color: AppColors.textFormField,
                  fontSize: 12,
                ),
              ),
              prefixIcon: PreIcon != null ? Transform.rotate(angle: -0.5,child:  Icon(PreIcon)) : null,
              prefixIconColor:  AppColors.textFormField,

                suffixIcon: InkWell(
                  onTap: (){
                    homeController.urlController.clear();
                    homeController.downloadUrl.value="";
                  },
                    child: Icon(Icons.cancel_outlined)
                ),
                suffixIconColor:AppColors.textFormField ,


                enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.grey,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color:AppColors.textFormField, // same as default
                ),
                borderRadius: BorderRadius.circular(20),
              )
            ),
            cursorColor: AppColors.textFormField,


            style:  GoogleFonts.jost(
              textStyle:  TextStyle(
                color: AppColors.textFormField,
                fontWeight: FontWeight.w500,
                fontSize: 13,
              ),
            ),

          ),
        ),
      ),
    );
  }
}

import 'package:chat_app/core/utlis/app_colors.dart';
import 'package:chat_app/core/utlis/app_style.dart';
import 'package:chat_app/core/utlis/app_validator.dart';
import 'package:chat_app/ui/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

class Loginscreen extends StatelessWidget {
  const Loginscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return
        Stack(
          children: [
            Container(
              color:AppColors.whiteColor,

            ),
           Image.asset("assets/images/layer1.png",
           width: double.infinity,
             fit: BoxFit.cover,
           ),
            Scaffold(
              backgroundColor: Colors.transparent,

              appBar: AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                title:Text("Login Screen",style: TextStyle(
                  color:  AppColors.whiteColor,
                  fontSize: 30
                ),),
               centerTitle: true,
                actions: [
                 IconButton(onPressed: (){},
                     icon:Icon(Icons.app_registration, color: Colors.white,)

                 )
                ],
              ),

              body:Padding(
                padding: EdgeInsetsGeometry.directional(top: 300.0),
                child: Form(

                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        spacing: double.minPositive,
                                        children: [
                      Text(
                        "Email",
                        style: AppStyles.medium18Header.copyWith(color: AppColors.blueColor),
                      ),
                      CustomTextFormField(
                        hintStyle: AppStyles.light16White,
                        borderColor: AppColors.blueColor,
                        controller: TextEditingController(),
                        label: Text("Email"),
                        hintText: "your mail",
                        validator: AppValidators.validateEmail,
                        filledColor: AppColors.whiteColor,
                      
                      ) ,Text(
                        "Password",
                                            style: AppStyles.medium18Header.copyWith(color: AppColors.blueColor),
                      ),
                      CustomTextFormField(
                        isPassword: true,
                        keyboardType: TextInputType.visiblePassword,
                        isObscureText: true,
                        hintText: "enter your password",
                        hintStyle: AppStyles.light18HintText,
                        filledColor: AppColors.whiteColor,
                        borderColor: AppColors.blueColor,

                        validator: AppValidators.validatePassword,
                        suffixIcon: IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.visibility_off)),
                      ),
                                        ],
                                      ),
                    )),
              ),
            )
          ],


    );
  }
}

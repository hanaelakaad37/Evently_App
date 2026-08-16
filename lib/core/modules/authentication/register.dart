import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';

import '../../config/gen/assets.gen.dart';
import '../../config/theme/app_colors.dart';
import '../../provider/setting_provider.dart';
import '../../routes/app_routes_name.dart';
import '../../services/Snackbar_service.dart';
import '../../utills/firebase_auth_service.dart';
import '../widegets/button_widget.dart';
import '../widegets/text_input.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {

final _formKey =GlobalKey<FormState>();
final _nameController= TextEditingController();
final _emailController= TextEditingController();
final _passwordController= TextEditingController();
final _confirmPasswordController= TextEditingController();


  @override
  Widget build(BuildContext context) {
      final SettingProvider provider =Provider.of<SettingProvider>(context);
      final theme=Theme.of(context);
          return Scaffold(
          appBar: AppBar(
          title:Center(child:  Assets.images.evently2.image()) ,
          ),
          body: Padding(
          padding: const EdgeInsets.symmetric(horizontal:16),
          child: Column(
          children: [
          SizedBox(height: 32,),
          Align(alignment: Alignment.bottomLeft,
          child: Text("Create your account",
          style: theme.textTheme.headlineSmall?.copyWith(color: provider.isDark()?AppColors.white:AppColors.mainColor,),),),

          Form(
            autovalidateMode: AutovalidateMode.onUserInteraction,
          key:_formKey,
          child: Column(
          children: [
            SizedBox(height: 16,),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextInput(
               validator:(value){
                 if(value==null || value.trim().isEmpty){
                   return "Please Enter name";
                 }
                 return null;
               },
                controller:_nameController ,
                  hintTextValue: "Enter your name",prefixIcon: Assets.icons.user),

            ),

            Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextInput(
                  validator: (value){
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }

                    final emailRegex = RegExp(
                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                    );

                    if (!emailRegex.hasMatch(value)) {
                      return 'Please enter a valid email';
                    }

                    return null;
                  },
                    controller:_emailController ,
                    hintTextValue: "Enter your email",prefixIcon: Assets.icons.sms),

            ),


              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextInput(
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }

                      final passwordRegex = RegExp(
                        r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[!@#$%^&*(),.?":{}|<>]).{8,}$',
                      );

                      if (!passwordRegex.hasMatch(value)) {
                        return 'Password must contain 8+ characters,\n'
                            'uppercase, lowercase, number and special character';
                      }

                      return null;
                    },
                  controller: _passwordController,
                    hintTextValue: "Enter your password", prefixIcon: Assets.icons.lock,suffixIcon: const Icon(Icons.visibility_off_outlined),isPassword: true),
              ),


            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextInput(
                validator: (value){
                  if(value!=_passwordController.text){
                    return "Passwords Don't Match";
                  }
                  return null;
                },
                  controller: _confirmPasswordController,
                  hintTextValue: "Confirm your password", prefixIcon: Assets.icons.lock,suffixIcon: const Icon(Icons.visibility_off_outlined),isPassword: true),
            ),
          ],
          )),


          SizedBox(height: 32,),
          ButtonWidget(
          btnText: "Sign up",
          onPressed: (){
            if(_formKey.currentState!.validate()){
              EasyLoading.show();
              FirebaseAuthService.createAccount(_emailController.text, _passwordController.text
              ).then((value){
                EasyLoading.dismiss();
                if(value){
                  BotToastService.showSuccessMessage("Account Had been created Successfully!");
                  Navigator.pushReplacementNamed(
                    context,
                    AppRoutesName.loginRoute,
                  );
                }
              });
            }
          }

          ),


          SizedBox(height: 32,),



          Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          Text("Already have an account? ",style: theme.textTheme.bodyMedium,),
          GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap:() {
          Navigator.pushReplacementNamed(
          context, AppRoutesName.loginRoute);
          },
          child: Text("Login "
          ,style: theme.textTheme.bodyMedium?.copyWith(
          color: AppColors.mainColor,
          decoration: TextDecoration.underline,
          decorationColor: AppColors.mainColor),),
          )
          ],),



          SizedBox(height: 32,),
          Row(
          children: [
          Expanded(child: Divider(indent:40,color: provider.isDark()?AppColors.strokeDark:AppColors.stroke,)),
          Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text("Or",style: theme.textTheme.bodyLarge?.copyWith(color: provider.isDark()?AppColors.mainColorDark:AppColors.mainColor),),
          ),
          Expanded(child: Divider(endIndent:40,color: provider.isDark()?AppColors.strokeDark:AppColors.stroke,)),
          ]),
          SizedBox(height: 20),
          ButtonWidget(
          btnText: "Sign up with Google",
          icon: Assets.images.google,
          btnColor:provider.isDark()?AppColors.inputsDark:AppColors.white,
          borderColor:provider.isDark()?AppColors.strokeDark:AppColors.stroke,
          btnTextFontSize: 18,
          btnTextColor:provider.isDark()?AppColors.mainColorDark:AppColors.mainColor,
          )

          ]
          ),
          ),
          );
  }
}

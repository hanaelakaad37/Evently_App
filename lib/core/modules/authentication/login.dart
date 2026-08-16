import 'package:evently/core/config/theme/app_colors.dart';
import 'package:evently/core/modules/layout/layout_view.dart';
import 'package:evently/core/modules/widegets/button_widget.dart';
import 'package:evently/core/modules/widegets/text_input.dart';
import 'package:evently/core/routes/app_routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';

import '../../config/gen/assets.gen.dart';
import '../../provider/setting_provider.dart';
import '../../utills/firebase_auth_service.dart';
class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formKey =GlobalKey<FormState>();
  final _emailController= TextEditingController();
  final _passwordController= TextEditingController();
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
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 32,),
              Align(alignment: Alignment.bottomLeft,
                child: Text("Login to your account",
                  style: theme.textTheme.headlineSmall?.copyWith(color: provider.isDark()?AppColors.white:AppColors.mainColor,),),),
              Form(
                key:_formKey,
                  child: Column(
                children: [
                  SizedBox(height: 16,),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextInput(
                    controller: _emailController,
                      validator:(value){
                        if(value==null || value.trim().isEmpty){
                          return "Please Enter Your Email";
                        }
                        return null;
                      },
                      hintTextValue: "Enter your email",
                      prefixIcon: Assets.icons.sms),
                ),
          
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextInput(
                      controller: _passwordController,
                      validator:(value){
                        if(value==null || value.trim().isEmpty){
                          return "Please Enter Your Password";
                        }
                        return null;
                      },
                      hintTextValue: "Enter your password", prefixIcon: Assets.icons.lock,suffixIcon: const Icon(Icons.visibility_off_outlined),isPassword: true
                      ,),
                  ),
                  SizedBox(height: 16,),
                ],
              )),
          
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap:(){Navigator.pushReplacementNamed(
                    context, AppRoutesName.forgetPasswordRoute);},
                child:      Align(alignment: Alignment.bottomRight,child:  Text("Forget Password? "
                  ,style: theme.textTheme.titleSmall?.copyWith(
                      color: AppColors.mainColor,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.mainColor),),),
              ),
              SizedBox(height: 32,),
              ButtonWidget(
                  btnText: "Login",
                  onPressed: (){
                    if(_formKey.currentState!.validate()){
                      EasyLoading.show();
                      FirebaseAuthService.login(_emailController.text, _passwordController.text
                      ).then((value){
                        EasyLoading.dismiss();
                        if(value){
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            AppRoutesName.layoutRoute,
                                (route) => false,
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
                  Text("Don’t have an account ? ",style: theme.textTheme.bodyMedium,),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap:() {
                      Navigator.pushReplacementNamed(
                          context, AppRoutesName.registerRoute);
                    },
                    child: Text("Signup "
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
          
                btnText: "Login with Google",
                icon: Assets.images.google,
                btnColor:provider.isDark()?AppColors.inputsDark:AppColors.white,
                borderColor:provider.isDark()?AppColors.strokeDark:AppColors.stroke,
                btnTextFontSize: 18,
                btnTextColor:provider.isDark()?AppColors.mainColorDark:AppColors.mainColor,
              )
          
            ]
          ),
        ),
      ),
    );
  }
}

import 'package:evently/core/config/gen/assets.gen.dart';
import 'package:evently/core/config/theme/app_colors.dart';
import 'package:flutter/material.dart';

class TextInput extends StatefulWidget {

  final String hintTextValue;
  final SvgGenImage prefixIcon;
  final Widget? suffixIcon;
  final bool isPassword;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  const TextInput({
    super.key,
    required this.hintTextValue,
    required this.prefixIcon,
    this.suffixIcon,
    this.isPassword=false,
    this.controller,
    this.validator
  });

  @override
  State<TextInput> createState() => _TextInputState();
}

class _TextInputState extends State<TextInput> {
  bool isObscure = true;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TextFormField(
      validator: widget.validator,
      controller: widget.controller,
      obscureText: widget.isPassword? isObscure: false,
      decoration: InputDecoration(


        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16),borderSide:BorderSide(color: AppColors.stroke)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16),borderSide:BorderSide(color: AppColors.stroke)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16),borderSide:BorderSide(color: AppColors.stroke)),
        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16),borderSide:BorderSide(color: AppColors.red)),

        fillColor: AppColors.white,
        filled: true,
        hintText: widget.hintTextValue,
        hintStyle:theme.textTheme.bodyMedium?.copyWith(color: AppColors.secText),
        prefixIcon:Padding(padding: const EdgeInsets.all(8),
          child:  widget.prefixIcon.svg(),
          ),

        prefixIconConstraints: BoxConstraints(
          minHeight: 24,
          minWidth: 24,
        ),
       suffixIcon:Padding(padding: const EdgeInsets.all(8),
         child:widget.isPassword? GestureDetector(
           onTap: (){

             setState(() {
               isObscure = !isObscure;
             });
           },
           child: Icon(isObscure? Icons.visibility_off_outlined:Icons.visibility_outlined)
         )
        : widget.suffixIcon,
       ),
      ),
    );
  }
}

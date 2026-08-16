import 'package:evently/core/config/gen/assets.gen.dart';
import 'package:flutter/material.dart';

import '../../config/theme/app_colors.dart';
class ButtonWidget extends StatefulWidget {
  final String btnText ;
  final VoidCallback? onPressed;
  final AssetGenImage? icon;
  final Color? btnColor;
  final Color? btnTextColor;
  final Color? borderColor;
  final double? btnTextFontSize;
  const ButtonWidget({super.key,required this.btnText, this.onPressed, this.icon,this.btnTextColor= AppColors.white,this.btnColor=AppColors.mainColor,this.btnTextFontSize=20,this.borderColor});

  @override
  State<ButtonWidget> createState() => _ButtonWidgetState();
}

class _ButtonWidgetState extends State<ButtonWidget> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return   TextButton(
      onPressed:widget.onPressed,
        child: Container(
          width: double.infinity,
          height: 52,


          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: widget.btnColor,
            border: Border.all(
              color:widget.borderColor?? Colors.transparent,
            )
          ),
          child:
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.icon != null)
                widget.icon!.image(
                  width: 24,
                  height: 24,
                ),
              SizedBox(width: 20,),
              Text(widget.btnText,style: theme.textTheme.titleMedium?.copyWith(fontSize: widget.btnTextFontSize,color:  widget.btnTextColor)),
            ],
          ),

            ),


    );
  }
}

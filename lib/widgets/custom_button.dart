import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_font.dart';

class CustomButton extends StatelessWidget {
  final String buttonType;
  final String buttonName;
  final Color fontColor;
  final Color outlineColor;
  final VoidCallback onPressed; 

  const CustomButton({
    super.key,
    this.buttonType = 'elevated',
    required this.buttonName,
    this.fontColor = Colors.white, 
    required this.onPressed,
    this.outlineColor = Colors.black,
  });

  @override
  Widget build(BuildContext context) {
    final double paddingHorizontal = ScreenUtil().setWidth(30);
    final double paddingVertical = ScreenUtil().setHeight(10);
    final double borderRadius = ScreenUtil().setSp(10);

    
    switch (buttonType) {
      case 'outlined':
        return OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            padding: EdgeInsets.symmetric(
              horizontal: paddingHorizontal,
              vertical: paddingVertical,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
            side: BorderSide(color: outlineColor),
          ),
          child: CustomFont(
            text: buttonName,
            fontSize: ScreenUtil().setSp(12),
            color: fontColor,
          ),
        );
      
      case 'text':
        return TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            padding: EdgeInsets.symmetric(
              horizontal: paddingHorizontal,
              vertical: paddingVertical,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          ),
          child: CustomFont(
            text: buttonName,
            fontSize: ScreenUtil().setSp(12),
            color: fontColor,
          ),
        );

      case 'elevated':
      default:
        return ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.symmetric(
              horizontal: paddingHorizontal,
              vertical: paddingVertical,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
            backgroundColor: outlineColor, 
          ),
          child: CustomFont(
            text: buttonName,
            fontSize: ScreenUtil().setSp(12),
            color: fontColor,
            fontWeight: FontWeight.bold,
          ),
        );
    }
  }
}
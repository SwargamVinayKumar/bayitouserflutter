import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/custom_color.dart';

class CustomGradientButton extends StatelessWidget {

  final String title;
  final VoidCallback onTap;
  final double height;
  final double width;
  final double borderRadius;
  final double fontSize;
  final FontWeight fontWeight;
  final Color? btnColor;
  final Color? textColor;
  final bool? loading;

  const CustomGradientButton({
    super.key,
    required this.title,
    required this.onTap,
    this.height = 50,
    this.width = double.infinity,
    this.borderRadius = 14,
    this.fontSize = 14,
    this.fontWeight = FontWeight.w700,
    this.btnColor = CustomColors.secondary,
    this.textColor = CustomColors.white,
    this.loading = false
  });
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          elevation: 0,
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            color: btnColor,
          ),
          child: Container(
            alignment: Alignment.center,
            child: loading == true ? const CircularProgressIndicator(color: CustomColors.white) :Text(
              title,
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: fontWeight,
                color: textColor,
              )
            ),
          ),
        ),
      ),
    );
  }
}
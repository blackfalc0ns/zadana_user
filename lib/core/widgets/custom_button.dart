import 'package:multivendorsapp/core/utils/constant/font_manger.dart';
import 'package:multivendorsapp/core/utils/constant/styles_manger.dart';
import 'package:multivendorsapp/core/utils/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isOutlined;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? outlineColor;
  final double? width;
  final double? height;
  final Widget? prefix;
  final Widget? suffix;
  final Widget? icon;
  final double size;
  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isOutlined = false,
    this.backgroundColor,
    this.textColor,
    this.width,
    this.height,
    this.prefix,
    this.suffix,
    this.icon,
    this.size = 18,
    this.outlineColor = AppColors.grey,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height ?? 45,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: isOutlined
            ? Border.all(color: outlineColor!,width: 0.5)
            : Border.all(color: Colors.transparent),
      ),
      child: MaterialButton(
        onPressed: isLoading ? null : onPressed,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: _buildButtonChild(size),
      ),
    );
  }

  Widget _buildButtonChild(double size) {
    if (isLoading) {
      return Row(
      mainAxisAlignment: MainAxisAlignment.center,

        children: [
          const SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
        ],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) icon!,
        SizedBox(width: 5),
        if (prefix != null) prefix!,
        Text(
          text,
          style: getBoldStyle(
            fontFamily: FontConstant.cairo,
            fontSize: size,
            color: textColor ?? Colors.white,
          ),
        ),
        if (suffix != null) suffix!,
      ],
    );
  }
}

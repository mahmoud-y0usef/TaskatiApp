import 'package:flutter/material.dart';
import 'package:taskati/core/utils/app_colors.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final double? width;
  final double? height;
  final double? fontSize;
  final FontWeight? fontWeight;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final bool isLoading;
  final IconData? icon;
  final bool isOutlined;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.width,
    this.height,
    this.fontSize,
    this.fontWeight,
    this.padding,
    this.borderRadius,
    this.isLoading = false,
    this.icon,
    this.isOutlined = false,
  });

  @override
  Widget build(BuildContext context) {
    final defaultBackgroundColor = isOutlined
        ? Colors.transparent
        : (backgroundColor ?? AppColors.first);
    final defaultTextColor = isOutlined
        ? (textColor ?? AppColors.first)
        : (textColor ?? Colors.white);

    Widget buttonChild;

    if (isLoading) {
      buttonChild = SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(defaultTextColor),
        ),
      );
    } else if (icon != null) {
      buttonChild = Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: defaultTextColor, size: fontSize ?? 16),
          const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(
              color: defaultTextColor,
              fontSize: fontSize ?? 16,
              fontWeight: fontWeight ?? FontWeight.bold,
            ),
          ),
        ],
      );
    } else {
      buttonChild = Text(
        text,
        style: TextStyle(
          color: defaultTextColor,
          fontSize: fontSize ?? 16,
          fontWeight: fontWeight ?? FontWeight.bold,
        ),
      );
    }

    return SizedBox(
      width: width,
      height: height ?? 56,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: defaultBackgroundColor,
          foregroundColor: defaultTextColor,
          padding:
              padding ??
              const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius ?? BorderRadius.circular(12),
            side: isOutlined
                ? BorderSide(color: textColor ?? AppColors.first, width: 2)
                : BorderSide.none,
          ),
          elevation: isOutlined ? 0 : 2,
        ),
        child: buttonChild,
      ),
    );
  }
}

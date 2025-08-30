import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';

class SocialSignInButton extends StatelessWidget {
  final String text;
  final String iconPath;
  final VoidCallback? onPressed;
  final bool isLoading;
  final Color backgroundColor;
  final Color textColor;

  const SocialSignInButton({
    Key? key,
    required this.text,
    required this.iconPath,
    this.onPressed,
    this.isLoading = false,
    this.backgroundColor = AppColors.white,
    this.textColor = AppColors.darkGray,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: AppDimensions.buttonHeight,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
            spreadRadius: 0,
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor.withOpacity(0.9),
          foregroundColor: textColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingLarge,
          ),
        ),
        child: isLoading
            ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(textColor),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Social icon placeholder - will be replaced with actual icons
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: _getIconColor(),
                    ),
                    child: Icon(
                      _getIconData(),
                      color: AppColors.white,
                      size: 16,
                    ),
                  ),
                  const SizedBox(width: AppDimensions.paddingMedium),
                  Expanded(
                    child: Text(
                      text,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Color _getIconColor() {
    if (iconPath.contains('google')) {
      return Colors.red;
    } else if (iconPath.contains('apple')) {
      return Colors.black;
    } else if (iconPath.contains('facebook')) {
      return Colors.blue;
    }
    return AppColors.primaryTeal;
  }

  IconData _getIconData() {
    if (iconPath.contains('google')) {
      return Icons.email;
    } else if (iconPath.contains('apple')) {
      return Icons.apple;
    } else if (iconPath.contains('facebook')) {
      return Icons.facebook;
    }
    return Icons.login;
  }
}
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';

class ReQstRLogo extends StatelessWidget {
  final double? width;
  final double? height;
  final double? fontSize;
  final bool showText;
  final Color? textColor;

  const ReQstRLogo({
    Key? key,
    this.width,
    this.height,
    this.fontSize,
    this.showText = true,
    this.textColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final logoWidth = width ?? AppDimensions.logoWidth;
    final logoHeight = height ?? AppDimensions.logoHeight;
    
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Logo bars (equalizer style)
        SizedBox(
          width: logoWidth,
          height: logoHeight * 0.8, // 80% of total height for bars
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Bar 1 - Red
              Expanded(
                child: _LogoBar(
                  color: AppColors.logoRed,
                  height: logoHeight * 0.65,
                ),
              ),
              const SizedBox(width: 2),
              
              // Bar 2 - Orange
              Expanded(
                child: _LogoBar(
                  color: AppColors.logoOrange,
                  height: logoHeight * 0.45,
                ),
              ),
              const SizedBox(width: 2),
              
              // Bar 3 - Green (tallest)
              Expanded(
                child: _LogoBar(
                  color: AppColors.logoGreen,
                  height: logoHeight * 0.8,
                ),
              ),
              const SizedBox(width: 2),
              
              // Bar 4 - Blue
              Expanded(
                child: _LogoBar(
                  color: AppColors.logoBlue,
                  height: logoHeight * 0.55,
                ),
              ),
              const SizedBox(width: 2),
              
              // Bar 5 - Red (tallest)
              Expanded(
                child: _LogoBar(
                  color: AppColors.logoRed,
                  height: logoHeight * 0.8,
                ),
              ),
              const SizedBox(width: 2),
              
              // Bar 6 - Orange (small)
              Expanded(
                child: _LogoBar(
                  color: AppColors.logoOrange,
                  height: logoHeight * 0.35,
                ),
              ),
              const SizedBox(width: 2),
              
              // Bar 7 - Green
              Expanded(
                child: _LogoBar(
                  color: AppColors.logoGreen,
                  height: logoHeight * 0.6,
                ),
              ),
              const SizedBox(width: 2),
              
              // Bar 8 - Yellow
              Expanded(
                child: _LogoBar(
                  color: AppColors.logoYellow,
                  height: logoHeight * 0.75,
                ),
              ),
            ],
          ),
        ),
        
        if (showText) ...[
          const SizedBox(height: AppDimensions.paddingMedium),
          // ReQstR Text
          Text(
            'ReQstR',
            style: theme.textTheme.displayMedium?.copyWith(
              fontSize: fontSize ?? 28,
              fontWeight: FontWeight.bold,
              color: textColor ?? AppColors.darkGray,
              letterSpacing: -1,
            ),
          ),
        ],
      ],
    );
  }
}

class _LogoBar extends StatelessWidget {
  final Color color;
  final double height;

  const _LogoBar({
    Key? key,
    required this.color,
    required this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        return Container(
          height: height,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(width / 2), // Rounded ends
          ),
        );
      },
    );
  }
}
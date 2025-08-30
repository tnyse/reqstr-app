import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../widgets/common/reqstr_logo.dart';
import '../../widgets/common/primary_button.dart';
import '../../services/navigation_service.dart';
import '../../core/constants/app_routes.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = '/splash';
  
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> 
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _startAnimations();
  }

  void _setupAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));
  }

  void _startAnimations() {
    _animationController.forward();
  }

  void _onScanCodePressed() {
    // Navigate to QR scanner
    NavigationService().pushNamed(AppRoutes.qrScanner);
  }

  void _onDJLoginPressed() {
    // Navigate to DJ login
    NavigationService().pushNamed(AppRoutes.djLogin);
  }

  void _onRegisterPressed() {
    // Navigate to user registration
    NavigationService().pushNamed(AppRoutes.register);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/dj.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.white.withOpacity(0.2),
                Colors.black.withOpacity(0.4),
              ],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingLarge,
                vertical: AppDimensions.paddingMedium,
              ),
              child: AnimatedBuilder(
                animation: _animationController,
                builder: (context, child) {
                  return FadeTransition(
                    opacity: _fadeAnimation,
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: Column(
                        children: [
                          // Top spacing
                          SizedBox(height: size.height * 0.1),
                          
                          // Logo Section
                          const ReQstRLogo(
                            width: 200,
                            height: 120,
                            showText: true,
                            textColor: AppColors.white,
                          ),
                          
                          // Flexible spacing
                          const Spacer(),
                          
                          // Main Action Buttons
                          Column(
                            children: [
                              // Scan Code Button (Primary Action)
                              PrimaryButton(
                                text: 'Scan Code',
                                onPressed: _onScanCodePressed,
                                backgroundColor: AppColors.primaryTeal,
                              ),
                              
                              const SizedBox(height: AppDimensions.paddingMedium),
                              
                              // DJ Login Button (Secondary Action)
                              PrimaryButton(
                                text: 'DJ Login',
                                onPressed: _onDJLoginPressed,
                                backgroundColor: AppColors.darkGray,
                                icon: const Icon(
                                  Icons.person,
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                          
                          // Bottom spacing and register link
                          SizedBox(height: size.height * 0.08),
                          
                          // Register Link
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                  spreadRadius: 0,
                                ),
                              ],
                            ),
                            child: TextButton(
                              onPressed: _onRegisterPressed,
                              style: TextButton.styleFrom(
                                backgroundColor: Colors.white.withOpacity(0.15),
                                foregroundColor: AppColors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppDimensions.paddingLarge,
                                  vertical: AppDimensions.paddingSmall,
                                ),
                              ),
                              child: Text(
                                'REGISTER',
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: AppColors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ),
                          ),
                          
                          // Bottom padding
                          const SizedBox(height: AppDimensions.paddingLarge),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
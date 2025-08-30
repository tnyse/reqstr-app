import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../widgets/common/reqstr_logo.dart';
import '../../widgets/common/primary_button.dart';
import '../../widgets/common/custom_text_field.dart';
import '../../widgets/common/social_signin_button.dart';
import '../../services/navigation_service.dart';
import '../../providers/auth_provider.dart';

class DJLoginScreen extends StatefulWidget {
  static const String routeName = '/dj-login';
  
  const DJLoginScreen({Key? key}) : super(key: key);

  @override
  State<DJLoginScreen> createState() => _DJLoginScreenState();
}

class _DJLoginScreenState extends State<DJLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = context.read<AuthProvider>();
    
    await authProvider.signInAsDJ(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );

    if (authProvider.isAuthenticated) {
      // Navigate to DJ Dashboard (TODO: implement route)
      NavigationService().pushNamedAndClearStack('/dj-dashboard');
    } else if (authProvider.errorMessage != null) {
      _showErrorDialog(authProvider.errorMessage!);
    }
  }

  void _handleGoogleSignIn() async {
    final authProvider = context.read<AuthProvider>();
    
    await authProvider.signInWithGoogle(type: UserType.dj);

    if (authProvider.isAuthenticated) {
      NavigationService().pushNamedAndClearStack('/dj-dashboard');
    } else if (authProvider.errorMessage != null) {
      _showErrorDialog(authProvider.errorMessage!);
    }
  }

  void _handleAppleSignIn() async {
    final authProvider = context.read<AuthProvider>();
    
    await authProvider.signInWithApple(type: UserType.dj);

    if (authProvider.isAuthenticated) {
      NavigationService().pushNamedAndClearStack('/dj-dashboard');
    } else if (authProvider.errorMessage != null) {
      _showErrorDialog(authProvider.errorMessage!);
    }
  }

  void _showErrorDialog(String message) {
    NavigationService().showAppDialog(
      child: AlertDialog(
        title: const Text('Login Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => NavigationService().pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
              padding: const EdgeInsets.all(AppDimensions.paddingLarge),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Back button
                    Align(
                      alignment: Alignment.topLeft,
                      child: IconButton(
                        onPressed: () => NavigationService().pop(),
                        icon: const Icon(
                          Icons.arrow_back,
                          color: AppColors.white,
                          size: 28,
                        ),
                      ),
                    ),
                    
                    // Logo
                    const ReQstRLogo(
                      width: 150,
                      height: 80,
                      showText: true,
                      textColor: AppColors.white,
                    ),
                    
                    const SizedBox(height: AppDimensions.paddingLarge),
                    
                    // Title
                    Text(
                      'DJ Login',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    
                    const SizedBox(height: AppDimensions.paddingLarge * 2),
                    
                    // Email field
                    CustomTextField(
                      controller: _emailController,
                      labelText: 'Email',
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        if (!value.contains('@')) {
                          return 'Please enter a valid email';
                        }
                        return null;
                      },
                    ),
                    
                    const SizedBox(height: AppDimensions.paddingMedium),
                    
                    // Password field
                    CustomTextField(
                      controller: _passwordController,
                      labelText: 'Password',
                      obscureText: _obscurePassword,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }
                        if (value.length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                        icon: Icon(
                          _obscurePassword ? Icons.visibility : Icons.visibility_off,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                    
                    const Spacer(),
                    
                    // Login button
                    Consumer<AuthProvider>(
                      builder: (context, authProvider, child) {
                        return PrimaryButton(
                          text: 'Login as DJ',
                          onPressed: authProvider.isLoading ? null : _handleLogin,
                          isLoading: authProvider.isLoading,
                          backgroundColor: AppColors.primaryTeal,
                        );
                      },
                    ),
                    
                    const SizedBox(height: AppDimensions.paddingLarge),
                    
                    // Divider with "OR"
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 1,
                            color: AppColors.white.withOpacity(0.3),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppDimensions.paddingMedium,
                          ),
                          child: Text(
                            'OR',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            height: 1,
                            color: AppColors.white.withOpacity(0.3),
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: AppDimensions.paddingLarge),
                    
                    // Social sign-in buttons
                    Consumer<AuthProvider>(
                      builder: (context, authProvider, child) {
                        return Column(
                          children: [
                            SocialSignInButton(
                              text: 'Continue with Google',
                              iconPath: 'google',
                              onPressed: authProvider.isLoading ? null : _handleGoogleSignIn,
                              isLoading: authProvider.isLoading,
                            ),
                            const SizedBox(height: AppDimensions.paddingMedium),
                            SocialSignInButton(
                              text: 'Continue with Apple',
                              iconPath: 'apple',
                              onPressed: authProvider.isLoading ? null : _handleAppleSignIn,
                              isLoading: authProvider.isLoading,
                              backgroundColor: AppColors.darkGray,
                              textColor: AppColors.white,
                            ),
                          ],
                        );
                      },
                    ),
                    
                    const SizedBox(height: AppDimensions.paddingMedium),
                    
                    // Register link
                    TextButton(
                      onPressed: () {
                        // Navigate to registration with DJ type
                        NavigationService().pushNamed('/register?type=dj');
                      },
                      child: Text(
                        'New DJ? Create Account',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.white,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: AppDimensions.paddingLarge),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
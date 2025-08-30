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

class RegisterScreen extends StatefulWidget {
  static const String routeName = '/register';
  
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  UserType _selectedUserType = UserType.attendee;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleRegister() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = context.read<AuthProvider>();
    
    await authProvider.register(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text,
      type: _selectedUserType,
    );

    if (authProvider.isAuthenticated) {
      // Navigate based on user type
      if (_selectedUserType == UserType.dj) {
        NavigationService().pushNamedAndClearStack('/dj-dashboard');
      } else {
        NavigationService().pushNamedAndClearStack('/home');
      }
    } else if (authProvider.errorMessage != null) {
      _showErrorDialog(authProvider.errorMessage!);
    }
  }

  void _handleGoogleSignIn() async {
    final authProvider = context.read<AuthProvider>();
    
    await authProvider.signInWithGoogle(type: _selectedUserType);

    if (authProvider.isAuthenticated) {
      if (_selectedUserType == UserType.dj) {
        NavigationService().pushNamedAndClearStack('/dj-dashboard');
      } else {
        NavigationService().pushNamedAndClearStack('/home');
      }
    } else if (authProvider.errorMessage != null) {
      _showErrorDialog(authProvider.errorMessage!);
    }
  }

  void _handleAppleSignIn() async {
    final authProvider = context.read<AuthProvider>();
    
    await authProvider.signInWithApple(type: _selectedUserType);

    if (authProvider.isAuthenticated) {
      if (_selectedUserType == UserType.dj) {
        NavigationService().pushNamedAndClearStack('/dj-dashboard');
      } else {
        NavigationService().pushNamedAndClearStack('/home');
      }
    } else if (authProvider.errorMessage != null) {
      _showErrorDialog(authProvider.errorMessage!);
    }
  }

  void _showErrorDialog(String message) {
    NavigationService().showAppDialog(
      child: AlertDialog(
        title: const Text('Registration Error'),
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
            child: SingleChildScrollView(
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
                      width: 120,
                      height: 60,
                      showText: true,
                      textColor: AppColors.white,
                    ),
                    
                    const SizedBox(height: AppDimensions.paddingMedium),
                    
                    // Title
                    Text(
                      'Create Account',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    
                    const SizedBox(height: AppDimensions.paddingLarge),
                    
                    // User type selection
                    Container(
                      padding: const EdgeInsets.all(AppDimensions.paddingMedium),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.white.withOpacity(0.1),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Account Type',
                            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: AppColors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: AppDimensions.paddingSmall),
                          Row(
                            children: [
                              Expanded(
                                child: RadioListTile<UserType>(
                                  title: const Text(
                                    'Attendee',
                                    style: TextStyle(color: AppColors.white),
                                  ),
                                  value: UserType.attendee,
                                  groupValue: _selectedUserType,
                                  onChanged: (UserType? value) {
                                    setState(() {
                                      _selectedUserType = value!;
                                    });
                                  },
                                  activeColor: AppColors.primaryTeal,
                                ),
                              ),
                              Expanded(
                                child: RadioListTile<UserType>(
                                  title: const Text(
                                    'DJ',
                                    style: TextStyle(color: AppColors.white),
                                  ),
                                  value: UserType.dj,
                                  groupValue: _selectedUserType,
                                  onChanged: (UserType? value) {
                                    setState(() {
                                      _selectedUserType = value!;
                                    });
                                  },
                                  activeColor: AppColors.primaryTeal,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: AppDimensions.paddingLarge),
                    
                    // Name field
                    CustomTextField(
                      controller: _nameController,
                      labelText: 'Full Name',
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your name';
                        }
                        return null;
                      },
                    ),
                    
                    const SizedBox(height: AppDimensions.paddingMedium),
                    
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
                          return 'Please enter a password';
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
                    
                    const SizedBox(height: AppDimensions.paddingMedium),
                    
                    // Confirm Password field
                    CustomTextField(
                      controller: _confirmPasswordController,
                      labelText: 'Confirm Password',
                      obscureText: _obscureConfirmPassword,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please confirm your password';
                        }
                        if (value != _passwordController.text) {
                          return 'Passwords do not match';
                        }
                        return null;
                      },
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obscureConfirmPassword = !_obscureConfirmPassword;
                          });
                        },
                        icon: Icon(
                          _obscureConfirmPassword ? Icons.visibility : Icons.visibility_off,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: AppDimensions.paddingLarge * 2),
                    
                    // Register button
                    Consumer<AuthProvider>(
                      builder: (context, authProvider, child) {
                        return PrimaryButton(
                          text: 'Create Account',
                          onPressed: authProvider.isLoading ? null : _handleRegister,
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
                    
                    // Login link
                    TextButton(
                      onPressed: () => NavigationService().pop(),
                      child: Text(
                        'Already have an account? Sign In',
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
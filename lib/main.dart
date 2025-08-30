import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'core/themes/app_theme.dart';
import 'core/constants/app_routes.dart';
import 'services/navigation_service.dart';
import 'features/auth/splash_screen.dart';
import 'features/auth/dj_login_screen.dart';
import 'features/auth/register_screen.dart';
import 'providers/provider_setup.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  
  runApp(const ReQstRApp());
}

class ReQstRApp extends StatelessWidget {
  const ReQstRApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ProviderSetup(
      child: MaterialApp(
      title: 'ReQstR',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      
      // Navigation
      navigatorKey: NavigationService().navigationKey,
      initialRoute: AppRoutes.splash,
      
      // Route generation
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case AppRoutes.splash:
            return MaterialPageRoute(
              builder: (_) => const SplashScreen(),
              settings: settings,
            );
            
          case AppRoutes.djLogin:
            return MaterialPageRoute(
              builder: (_) => const DJLoginScreen(),
              settings: settings,
            );
            
          case AppRoutes.register:
            return MaterialPageRoute(
              builder: (_) => const RegisterScreen(),
              settings: settings,
            );
            
          // Add more routes as they are created
          default:
            return MaterialPageRoute(
              builder: (_) => Scaffold(
                appBar: AppBar(
                  title: const Text('Page Not Found'),
                ),
                body: const Center(
                  child: Text(
                    'Page not found',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
              settings: settings,
            );
        }
      },
      
      // Handle unknown routes
      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(
              title: const Text('Error'),
            ),
            body: const Center(
              child: Text(
                'Unknown route',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
        );
      },
      ),
    );
  }
}
/// Application Route Constants
/// Central location for all route names
class AppRoutes {
  // Auth Routes
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String djLogin = '/dj-login';
  static const String forgotPassword = '/forgot-password';
  
  // Main App Routes
  static const String home = '/home';
  static const String qrScanner = '/qr-scanner';
  static const String djProfile = '/dj-profile';
  
  // Request Routes
  static const String makeRequest = '/make-request';
  static const String requestHistory = '/request-history';
  static const String currentRequests = '/current-requests';
  
  // DJ Dashboard Routes
  static const String djDashboard = '/dj-dashboard';
  static const String playedRequests = '/played-requests';
  static const String manageRequests = '/manage-requests';
  static const String djSettings = '/dj-settings';
  
  // Profile Routes
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String settings = '/settings';
  static const String changePassword = '/change-password';
  
  // Payment Routes
  static const String payment = '/payment';
  static const String paymentSuccess = '/payment-success';
  static const String paymentFailed = '/payment-failed';
  
  // Chat Routes
  static const String chat = '/chat';
  
  // Private constructor to prevent instantiation
  AppRoutes._();
}
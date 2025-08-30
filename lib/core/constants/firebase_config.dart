/// Firebase Configuration Constants
/// Environment-specific Firebase settings
class FirebaseConfig {
  // Development Environment
  static const String devProjectId = 'reqstr-dev';
  static const String devApiKey = 'your-dev-api-key';
  static const String devAppId = 'your-dev-app-id';
  static const String devMessagingSenderId = 'your-dev-sender-id';
  static const String devStorageBucket = 'reqstr-dev.appspot.com';
  
  // Test Environment
  static const String testProjectId = 'reqstr-test';
  static const String testApiKey = 'your-test-api-key';
  static const String testAppId = 'your-test-app-id';
  static const String testMessagingSenderId = 'your-test-sender-id';
  static const String testStorageBucket = 'reqstr-test.appspot.com';
  
  // Production Environment
  static const String prodProjectId = 'reqstr-prod';
  static const String prodApiKey = 'your-prod-api-key';
  static const String prodAppId = 'your-prod-app-id';
  static const String prodMessagingSenderId = 'your-prod-sender-id';
  static const String prodStorageBucket = 'reqstr-prod.appspot.com';
  
  // Environment Detection
  static const String _currentEnvironment = String.fromEnvironment(
    'ENV',
    defaultValue: 'dev',
  );
  
  // Current Configuration Getters
  static String get currentProjectId {
    switch (_currentEnvironment) {
      case 'prod':
        return prodProjectId;
      case 'test':
        return testProjectId;
      case 'dev':
      default:
        return devProjectId;
    }
  }
  
  static String get currentApiKey {
    switch (_currentEnvironment) {
      case 'prod':
        return prodApiKey;
      case 'test':
        return testApiKey;
      case 'dev':
      default:
        return devApiKey;
    }
  }
  
  static String get currentAppId {
    switch (_currentEnvironment) {
      case 'prod':
        return prodAppId;
      case 'test':
        return testAppId;
      case 'dev':
      default:
        return devAppId;
    }
  }
  
  static String get currentMessagingSenderId {
    switch (_currentEnvironment) {
      case 'prod':
        return prodMessagingSenderId;
      case 'test':
        return testMessagingSenderId;
      case 'dev':
      default:
        return devMessagingSenderId;
    }
  }
  
  static String get currentStorageBucket {
    switch (_currentEnvironment) {
      case 'prod':
        return prodStorageBucket;
      case 'test':
        return testStorageBucket;
      case 'dev':
      default:
        return devStorageBucket;
    }
  }
  
  static bool get isProduction => _currentEnvironment == 'prod';
  static bool get isDevelopment => _currentEnvironment == 'dev';
  static bool get isTest => _currentEnvironment == 'test';
  
  // Private constructor to prevent instantiation
  FirebaseConfig._();
}
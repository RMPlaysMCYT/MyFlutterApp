class AppConstants {
  // API Configuration
  static const String baseUrl = 'https://your-laravel-api.com/api';
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;
  
  // Storage Keys
  static const String tokenKey = 'api_token';
  static const String userKey = 'user';
  static const String themeKey = 'theme_mode';
  
  // App Info
  static const String appName = 'Item System';
  static const String version = '1.0.0';
  
  // Routes
  static const String routeSplash = '/splash';
  static const String routeLogin = '/login';
  static const String routeRegister = '/register';
  static const String routeHome = '/home';
  static const String routeItems = '/items';
  static const String routeCreateItem = '/items/create';
  static const String routeEditItem = '/items/edit';
  static const String routeProfile = '/profile';
  static const String routeEditProfile = '/profile/edit';
  static const String routeSettings = '/settings';
  static const String routeChangePassword = '/change-password';
  
  // Validation Patterns
  static final RegExp emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
  );
  static final RegExp passwordRegex = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$'
  );
  
  // Colors
  static const int primaryColorValue = 0xFF2196F3;
  static const int secondaryColorValue = 0xFF9C27B0;
  static const int successColorValue = 0xFF4CAF50;
  static const int errorColorValue = 0xFFF44336;
  static const int warningColorValue = 0xFFFF9800;
  
  // Pagination
  static const int itemsPerPage = 20;
}
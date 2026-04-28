class AppConstants {
  AppConstants._();

  // Animation Durations
  static const Duration defaultDuration = Duration(milliseconds: 300);
  static const Duration fastDuration = Duration(milliseconds: 150);
  static const Duration slowDuration = Duration(milliseconds: 500);
  static const Duration heroFlightDuration = Duration(milliseconds: 400);
  static const Duration pageTransitionDuration = Duration(milliseconds: 350);
  static const Duration staggerDelay = Duration(milliseconds: 80);

  // Glass Blur
  static const double glassBlurSigma = 12.0;
  static const double glassBlurLight = 8.0;
  static const double glassBlurHeavy = 20.0;

  // Border Radius
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  static const double radiusXL = 20.0;
  static const double radiusXXL = 28.0;
  static const double radiusRound = 50.0;

  // Padding
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXL = 32.0;

  // App Info
  static const String appName = 'EzyHouse';
  static const String appTagline = 'Find the perfect Place to live life.';

  // Demo placeholder images
  static const List<String> demoPropertyImages = [
    'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800',
    'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800',
    'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800',
    'https://images.unsplash.com/photo-1564013799919-ab600027ffc6?w=800',
    'https://images.unsplash.com/photo-1493809842364-78817add7ffb?w=800',
  ];

  static const List<String> demoOfficeImages = [
    'https://images.unsplash.com/photo-1497366216548-37526070297c?w=800',
    'https://images.unsplash.com/photo-1497366811353-6870744d04b2?w=800',
    'https://images.unsplash.com/photo-1524758631624-e2822e304c36?w=800',
  ];

  static const List<String> demoPGImages = [
    'https://images.unsplash.com/photo-1555854877-bab0e564b8d5?w=800',
    'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=800',
  ];

  static const List<String> demoShopImages = [
    'https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=800',
    'https://images.unsplash.com/photo-1528698827591-e19cef791f48?w=800',
  ];

  static const String demoAvatarUrl =
      'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200';
}

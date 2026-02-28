class AppRoutes {
  // Ana rotalar
  static const String splash = '/';
  static const String location = '/location';
  static const String selectAddress = '/location/select-address';
  
  // Auth rotaları
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  
  // Ana uygulama rotaları
  static const String home = '/home';
  static const String search = '/search';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String navigation = '/navigation';
  
  // Detay rotaları
  static const String vendorDetail = '/vendor';
  static const String productDetail = '/product';
  static const String orderTracking = '/order';
  
  // Yardımcı metodlar
  static String vendorDetailPath(String id) => '$vendorDetail/$id';
  static String productDetailPath(String id) => '$productDetail/$id';
  static String orderTrackingPath(String id) => '$orderTracking/$id';
  
  // Search with query parameters
  static String searchPath(String query, {String? category}) {
    if (category != null) {
      return '$search?q=$query&category=$category';
    }
    return '$search?q=$query';
  }
}

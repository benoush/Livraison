class ApiConfig {
  // DÉVELOPPEMENT LOCAL
  // Pour Android Emulator
  static const String baseUrl = 'http://10.0.2.2:8000/api';

  // Pour iOS Simulator
  // static const String baseUrl = 'http://localhost:8000/api';

  // Pour appareil physique (utilisez votre IP locale)
  // static const String baseUrl = 'http://192.168.1.100:8000/api';

  // PRODUCTION
  // static const String baseUrl = 'https://votre-domaine.com/api';

  // Endpoints Auth
  static const String login = '$baseUrl/login';
  static const String register = '$baseUrl/register';
  static const String logout = '$baseUrl/logout';
  static const String getUser = '$baseUrl/user';

  // Endpoints Categories & Stores
  static const String categories = '$baseUrl/categories';
  static const String stores = '$baseUrl/stores';
  static String storeDetail(int id) => '$baseUrl/stores/$id';
  static String storeProducts(int id) => '$baseUrl/stores/$id/products';

  // Endpoints Orders
  static const String orders = '$baseUrl/orders';
  static String orderDetail(int id) => '$baseUrl/orders/$id';
  static String trackOrder(int id) => '$baseUrl/orders/$id/track';

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
final class NetworkConfig {
  const NetworkConfig._();

  static const String baseUrl = 'https://api.themoviedb.org';
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 30);
}

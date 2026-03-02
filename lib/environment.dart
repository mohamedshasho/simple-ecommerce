class Environment {
  static const bool devMode = bool.fromEnvironment('DEV_MODE');

  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://fakestoreapi.com',
  );
}

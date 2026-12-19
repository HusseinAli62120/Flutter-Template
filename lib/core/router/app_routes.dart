// Route name definitions & public routes

abstract final class AppRoutes {
  static const String index = '/';
  static const String login = '/login';
  static const String signup = '/signup';

  // Public routes
  static const Set<String> authRoutes = <String>{login, signup};
}

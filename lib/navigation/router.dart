class AppRouter {
  final String path;
  final String name;
  AppRouter({required this.path, required this.name});
}

class Routes {
  static AppRouter screenHome = AppRouter(
    path: '/screenHome',
    name: 'screenHome',
  );
  static AppRouter screenAnalysis = AppRouter(
    path: '/screenAnalysis',
    name: 'screenAnalysis',
  );
  static AppRouter screenGoals = AppRouter(
    path: '/screenGoals',
    name: 'screenGoals',
  );
  static AppRouter screenSettings = AppRouter(
    path: '/screenSettings',
    name: 'screenSettings',
  );
}

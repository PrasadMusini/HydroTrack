import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sipnudge_task/navigation/router.dart';
import 'package:sipnudge_task/screens/analysis/analysis_screen.dart';
import 'package:sipnudge_task/screens/goals/goals_screen.dart';
import 'package:sipnudge_task/screens/home/home_screen.dart';
import 'package:sipnudge_task/screens/main_screen.dart';
import 'package:sipnudge_task/screens/settings/settings_screen.dart';

class GoRouterConfig {
  final String? initialRoute;

  final GlobalKey<NavigatorState> _rootNavigatorKey =
      GlobalKey<NavigatorState>();

  final GlobalKey<NavigatorState> _homeBranchNavigatorKey =
      GlobalKey<NavigatorState>();
  final GlobalKey<NavigatorState> _analysisBranchNavigatorKey =
      GlobalKey<NavigatorState>();
  final GlobalKey<NavigatorState> _goalsBranchNavigatorKey =
      GlobalKey<NavigatorState>();
  final GlobalKey<NavigatorState> _settingsBranchNavigatorKey =
      GlobalKey<NavigatorState>();

  late final GoRouter router;

  GoRouterConfig(this.initialRoute) {
    router = GoRouter(
      initialLocation: initialRoute,
      navigatorKey: _rootNavigatorKey,
      debugLogDiagnostics: true,
      errorPageBuilder: (context, state) {
        return const CupertinoPage(
          child: Scaffold(body: Center(child: Text("Page not found"))),
        );
      },
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (context, state, child) =>
              MainScreen(navigationShell: child),
          branches: <StatefulShellBranch>[
            //MARK: 1: Home
            StatefulShellBranch(
              navigatorKey: _homeBranchNavigatorKey,
              routes: <RouteBase>[
                GoRoute(
                  path: Routes.screenHome.path,
                  name: Routes.screenHome.name,
                  builder: (context, state) => const HomeScreen(),
                ),
              ],
            ),
            //MARK: 2: Analysis
            StatefulShellBranch(
              navigatorKey: _analysisBranchNavigatorKey,
              routes: <RouteBase>[
                GoRoute(
                  path: Routes.screenAnalysis.path,
                  name: Routes.screenAnalysis.name,
                  builder: (context, state) => const AnalysisScreen(),
                ),
              ],
            ),
            //MARK: 3: Goals
            StatefulShellBranch(
              navigatorKey: _goalsBranchNavigatorKey,
              routes: <RouteBase>[
                GoRoute(
                  path: Routes.screenGoals.path,
                  name: Routes.screenGoals.name,
                  builder: (context, state) => const GoalsScreen(),
                ),
              ],
            ),
            //MARK: 4: Settings
            StatefulShellBranch(
              navigatorKey: _settingsBranchNavigatorKey,
              routes: <RouteBase>[
                GoRoute(
                  path: Routes.screenSettings.path,
                  name: Routes.screenSettings.name,
                  builder: (context, state) => const SettingsScreen(),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

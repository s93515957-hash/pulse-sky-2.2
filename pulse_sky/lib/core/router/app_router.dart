import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Centralized route paths and names for PULSE SKY 2.0.
abstract final class AppRoutes {
  // Route paths
  static const String home = '/';
  static const String run = '/run';
  static const String chat = '/chat';
  static const String profile = '/profile';

  // Named route identifiers
  static const String homeName = 'home';
  static const String runName = 'run';
  static const String chatName = 'chat';
  static const String profileName = 'profile';
}

/// Riverpod provider exposing the application's [GoRouter] instance.
final Provider<GoRouter> appRouterProvider = Provider<GoRouter>((Ref ref) {
  final GoRouter router = GoRouter(
    initialLocation: AppRoutes.home,
    debugLogDiagnostics: false,
    routes: <RouteBase>[
      GoRoute(
        path: AppRoutes.home,
        name: AppRoutes.homeName,
        builder: (BuildContext context, GoRouterState state) {
          return const _TempRouteScaffold(
            routeName: 'Home',
            routePath: AppRoutes.home,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.run,
        name: AppRoutes.runName,
        builder: (BuildContext context, GoRouterState state) {
          return const _TempRouteScaffold(
            routeName: 'Run',
            routePath: AppRoutes.run,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.chat,
        name: AppRoutes.chatName,
        builder: (BuildContext context, GoRouterState state) {
          return const _TempRouteScaffold(
            routeName: 'Chat',
            routePath: AppRoutes.chat,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.profile,
        name: AppRoutes.profileName,
        builder: (BuildContext context, GoRouterState state) {
          return const _TempRouteScaffold(
            routeName: 'Profile',
            routePath: AppRoutes.profile,
          );
        },
      ),
    ],
    errorBuilder: (BuildContext context, GoRouterState state) {
      return Scaffold(
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const Text('Route not found'),
                const SizedBox(height: 8),
                Text(
                  state.uri.toString(),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () => context.go(AppRoutes.home),
                  child: const Text('Return to Home'),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );

  ref.onDispose(router.dispose);
  return router;
});

/// TEMPORARY SCAFFOLDING ONLY:
/// Replace with real feature screens as each module is built.
class _TempRouteScaffold extends StatelessWidget {
  const _TempRouteScaffold({
    required this.routeName,
    required this.routePath,
  });

  final String routeName;
  final String routePath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(routeName),
              const SizedBox(height: 4),
              Text('Temporary scaffold ($routePath)'),
            ],
          ),
        ),
      ),
    );
  }
}

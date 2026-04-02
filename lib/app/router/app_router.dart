import 'package:fazi_fragrances_admin_panel/features/auth/application/auth_controller.dart';
import 'package:fazi_fragrances_admin_panel/features/auth/presentation/login_screen.dart';
import 'package:fazi_fragrances_admin_panel/features/categories/presentation/categories_screen.dart';
import 'package:fazi_fragrances_admin_panel/features/dashboard/presentation/dashboard_screen.dart';
import 'package:fazi_fragrances_admin_panel/features/perfumes/presentation/perfumes_screen.dart';
import 'package:fazi_fragrances_admin_panel/features/settings/presentation/settings_screen.dart';
import 'package:fazi_fragrances_admin_panel/shared/layout/admin_scaffold.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authControllerProvider);

  return GoRouter(
    initialLocation: '/dashboard',
    redirect: (context, state) {
      final isLoggingIn = state.matchedLocation == '/login';
      final isAuthenticated = authState.isAuthenticated;

      if (!isAuthenticated && !isLoggingIn) {
        return '/login';
      }

      if (isAuthenticated && isLoggingIn) {
        return '/dashboard';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => AdminScaffold(child: child),
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (context, state) => const DashboardScreen(),
          ),
          GoRoute(
            path: '/perfumes',
            builder: (context, state) => const PerfumesScreen(),
          ),
          GoRoute(
            path: '/categories',
            builder: (context, state) => const CategoriesScreen(),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      ),
    ],
  );
});

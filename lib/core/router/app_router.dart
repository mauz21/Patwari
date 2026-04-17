import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/screens/onboarding/onboarding_screen.dart';
import '../../presentation/screens/auth/login_screen.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/disputes/disputes_screen.dart';
import '../../presentation/screens/profile/profile_screen.dart';
import '../../presentation/screens/fard_request/fard_request_screen.dart';
import '../../presentation/screens/record_detail/record_detail_screen.dart';
import '../../presentation/screens/search/search_screen.dart';
import '../../presentation/screens/payment_history/payment_history_screen.dart';
import '../../presentation/screens/home/main_shell.dart';

/// App router with GoRouter — all named routes.
class AppRouter {
  AppRouter._();

  static const String onboarding = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String search = '/search';
  static const String disputes = '/disputes';
  static const String profile = '/profile';
  static const String fardRequest = '/fard-request';
  static const String recordDetail = '/record/:id';
  static const String paymentHistory = '/payment-history';

  static final GlobalKey<NavigatorState> _rootNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'root');
  static final GlobalKey<NavigatorState> _shellNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'shell');

  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: onboarding,
    debugLogDiagnostics: true,
    routes: [
      // Onboarding / Splash
      GoRoute(
        path: onboarding,
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),

      // Login
      GoRoute(
        path: login,
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),

      // Main shell with bottom navigation
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: home,
            name: 'home',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: search,
            name: 'search',
            builder: (context, state) => const SearchScreen(),
          ),
          GoRoute(
            path: disputes,
            name: 'disputes',
            builder: (context, state) => const DisputesScreen(),
          ),
          GoRoute(
            path: profile,
            name: 'profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),

      // Fard Request (full-screen, no bottom nav)
      GoRoute(
        path: fardRequest,
        name: 'fardRequest',
        builder: (context, state) => const FardRequestScreen(),
      ),

      // Record Detail (full-screen, no bottom nav)
      GoRoute(
        path: '/record/:id',
        name: 'recordDetail',
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return RecordDetailScreen(recordId: id);
        },
      ),

      // Payment History (full-screen, no bottom nav)
      GoRoute(
        path: paymentHistory,
        name: 'paymentHistory',
        builder: (context, state) => const PaymentHistoryScreen(),
      ),
    ],
  );
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/home/presentation/screens/main_shell.dart';
import '../../features/services/presentation/screens/service_detail_screen.dart';
import '../../features/profile/presentation/screens/artist_profile_screen.dart';
import '../../features/booking/presentation/screens/booking_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/messages/presentation/screens/messages_screen.dart';

class AppRoutes {
  static const splash        = '/';
  static const login         = '/login';
  static const register      = '/register';
  static const forgotPwd     = '/forgot-password';
  static const home          = '/home';
  static const dashboard     = '/dashboard';
  static const messages      = '/messages';
  static const profile       = '/profile';
  static const artistProfile = '/artist/:id';
  static const serviceDetail = '/services/:id';
  static const booking       = '/booking/:serviceId';
}

class AppRouter {
  static final _rootKey = GlobalKey<NavigatorState>();

  static final router = GoRouter(
    navigatorKey: _rootKey,
    initialLocation: AppRoutes.splash,
    redirect: (ctx, state) {
      final authState = ctx.read<AuthBloc>().state;
      final isAuth    = authState is AuthAuthenticated;
      final isGoing   = state.matchedLocation;
      final authRoutes = [AppRoutes.login, AppRoutes.register, AppRoutes.forgotPwd, AppRoutes.splash];

      if (!isAuth && !authRoutes.contains(isGoing)) return AppRoutes.login;
      if (isAuth  &&  authRoutes.contains(isGoing)) return AppRoutes.home;
      return null;
    },
    routes: [
      GoRoute(path: AppRoutes.splash,   builder: (_, __) => const SplashScreen()),
      GoRoute(path: AppRoutes.login,    builder: (_, __) => const LoginScreen()),
      GoRoute(path: AppRoutes.register, builder: (_, __) => const RegisterScreen()),
      GoRoute(path: AppRoutes.forgotPwd,builder: (_, __) => const ForgotPasswordScreen()),

      // Shell avec bottom nav
      ShellRoute(
        builder: (_, __, child) => MainShell(child: child),
        routes: [
          GoRoute(path: AppRoutes.home,      builder: (_, __) => const HomeScreen()),
          GoRoute(path: AppRoutes.dashboard, builder: (_, __) => const DashboardScreen()),
          GoRoute(path: AppRoutes.messages,  builder: (_, __) => const MessagesScreen()),
          GoRoute(
            path: AppRoutes.artistProfile,
            builder: (_, state) => ArtistProfileScreen(artistId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.serviceDetail,
            builder: (_, state) => ServiceDetailScreen(serviceId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.booking,
            builder: (_, state) => BookingScreen(serviceId: state.pathParameters['serviceId']!),
          ),
        ],
      ),
    ],
  );
}

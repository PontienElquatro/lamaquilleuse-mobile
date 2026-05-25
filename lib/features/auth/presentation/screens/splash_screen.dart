import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../bloc/auth_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/routes/app_router.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (ctx, state) {
        if (state is AuthAuthenticated)   ctx.go(AppRoutes.home);
        if (state is AuthUnauthenticated) ctx.go(AppRoutes.login);
      },
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.face_retouching_natural, size: 72, color: AppColors.white),
              const SizedBox(height: 16),
              Text('LaMaquilleuse',
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  color: AppColors.white, fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text('Votre beauté, notre passion',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.white.withOpacity(0.8)),
              ),
              const SizedBox(height: 48),
              const CircularProgressIndicator(color: AppColors.white, strokeWidth: 2),
            ],
          ),
        ),
      ),
    );
  }
}

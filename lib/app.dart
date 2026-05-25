// lib/app.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'core/routes/app_router.dart';
import 'core/di/injection.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

class LaMaquileuseApp extends StatelessWidget {
  const LaMaquileuseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (_) => getIt<AuthBloc>()..add(AuthCheckStatusEvent()),
        ),
      ],
      child: MaterialApp.router(
        title:            'LaMaquilleuse',
        debugShowCheckedModeBanner: false,
        theme:            AppTheme.light,
        darkTheme:        AppTheme.dark,
        themeMode:        ThemeMode.system,
        routerConfig:     AppRouter.router,
      ),
    );
  }
}

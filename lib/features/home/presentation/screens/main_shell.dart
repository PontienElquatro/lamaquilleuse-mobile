import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/routes/app_router.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';

class MainShell extends StatelessWidget {
  final Widget child;
  const MainShell({super.key, required this.child});

  int _currentIndex(BuildContext ctx) {
    final location = GoRouterState.of(ctx).matchedLocation;
    if (location.startsWith(AppRoutes.dashboard)) return 1;
    if (location.startsWith(AppRoutes.messages))  return 2;
    if (location.startsWith(AppRoutes.profile))   return 3;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final user = context.select((AuthBloc b) => b.state is AuthAuthenticated ? (b.state as AuthAuthenticated).user : null);
    final isArtist = user?.isArtist ?? false;

    return Scaffold(
      body: child,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.divider, width: 1)),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex(context),
          onTap: (i) {
            switch (i) {
              case 0: context.go(AppRoutes.home); break;
              case 1: context.go(AppRoutes.dashboard); break;
              case 2: context.go(AppRoutes.messages); break;
              case 3: context.go(AppRoutes.profile); break;
            }
          },
          items: [
            const BottomNavigationBarItem(icon: Icon(Icons.explore_outlined), activeIcon: Icon(Icons.explore), label: 'Explorer'),
            BottomNavigationBarItem(
              icon: Icon(isArtist ? Icons.dashboard_outlined : Icons.calendar_today_outlined),
              activeIcon: Icon(isArtist ? Icons.dashboard : Icons.calendar_today),
              label: isArtist ? 'Dashboard' : 'Mes RDV',
            ),
            const BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), activeIcon: Icon(Icons.chat_bubble), label: 'Messages'),
            const BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profil'),
          ],
        ),
      ),
    );
  }
}

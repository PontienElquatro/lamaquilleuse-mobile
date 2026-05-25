import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../routes/app_router.dart';

class MainShell extends StatelessWidget {
  final Widget child;
  const MainShell({super.key, required this.child});

  int _idx(BuildContext ctx) {
    final p = GoRouterState.of(ctx).uri.path;
    if (p.startsWith(AppRoutes.dashboard)) return 1;
    if (p.startsWith(AppRoutes.messages))  return 2;
    if (p.startsWith(AppRoutes.myProfile)) return 3;
    return 0;
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: child,
    bottomNavigationBar: BottomNavigationBar(
      currentIndex: _idx(context),
      onTap: (i) {
        final routes = [AppRoutes.home, AppRoutes.dashboard, AppRoutes.messages, AppRoutes.myProfile];
        context.go(routes[i]);
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.explore_outlined),   activeIcon: Icon(Icons.explore),     label: 'Explorer'),
        BottomNavigationBarItem(icon: Icon(Icons.dashboard_outlined),  activeIcon: Icon(Icons.dashboard),   label: 'Dashboard'),
        BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), activeIcon: Icon(Icons.chat_bubble), label: 'Messages'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline),      activeIcon: Icon(Icons.person),      label: 'Profil'),
      ],
    ),
  );
}

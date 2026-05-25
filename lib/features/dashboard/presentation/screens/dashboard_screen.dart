import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DashboardScreen')),
      body: const Center(
        child: Text('DashboardScreen — En cours de développement', style: TextStyle(color: AppColors.textSecondary)),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MessagesScreen')),
      body: const Center(
        child: Text('MessagesScreen — En cours de développement', style: TextStyle(color: AppColors.textSecondary)),
      ),
    );
  }
}

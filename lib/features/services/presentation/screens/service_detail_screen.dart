import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class ServiceDetailScreen extends StatelessWidget {
  final String serviceId;
  const ServiceDetailScreen({super.key, required this.serviceId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ServiceDetailScreen')),
      body: Center(
        child: Text('ServiceDetailScreen — $serviceId', style: const TextStyle(color: AppColors.textSecondary)),
      ),
    );
  }
}

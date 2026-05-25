import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class BookingScreen extends StatelessWidget {
  final String serviceId;
  const BookingScreen({super.key, required this.serviceId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BookingScreen')),
      body: Center(
        child: Text('BookingScreen — $serviceId', style: const TextStyle(color: AppColors.textSecondary)),
      ),
    );
  }
}

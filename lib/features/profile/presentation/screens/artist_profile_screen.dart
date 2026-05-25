import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class ArtistProfileScreen extends StatelessWidget {
  final String artistId;
  const ArtistProfileScreen({super.key, required this.artistId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ArtistProfileScreen')),
      body: Center(
        child: Text('ArtistProfileScreen — $artistId', style: const TextStyle(color: AppColors.textSecondary)),
      ),
    );
  }
}

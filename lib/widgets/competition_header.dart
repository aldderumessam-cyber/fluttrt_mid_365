import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class CompetitionHeader extends StatelessWidget {
  final String title;
  final bool isFavorite;

  const CompetitionHeader({
    super.key,
    required this.title,
    this.isFavorite = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: AppColors.headerBackground,
      child: Row(
        children: [
          if (isFavorite)
            const Icon(Icons.star, color: AppColors.favoriteRed, size: 16),
          if (isFavorite) const SizedBox(width: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isFavorite ? AppColors.favoriteRed : AppColors.primaryBlue,
            ),
          ),
        ],
      ),
    );
  }
}
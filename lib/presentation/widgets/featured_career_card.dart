import 'package:flutter/material.dart';

import '../../domain/entities/career.dart';

class FeaturedCareerCard extends StatelessWidget {
  const FeaturedCareerCard({
    super.key,
    required this.career,
    required this.onTap,
  });

  final Career career;
  final VoidCallback onTap;

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'computer':
        return Icons.computer_rounded;
      case 'medical':
        return Icons.medical_services_rounded;
      case 'gavel':
        return Icons.gavel_rounded;
      default:
        return Icons.auto_awesome_rounded;
    }
  }

  Color _parseColor(String hexColor) {
    final cleanHex = hexColor.replaceAll('#', '');
    return Color(int.parse('FF$cleanHex', radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    final color = _parseColor(career.colorHex);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 280,
        margin: const EdgeInsets.only(right: 14),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                _getIconData(career.iconName),
                color: Colors.white,
                size: 28,
              ),
            ),
            const Spacer(),
            Text(
              career.title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              career.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.92),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
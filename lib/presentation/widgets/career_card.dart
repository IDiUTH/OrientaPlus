import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../../domain/entities/career.dart';

class CareerCard extends StatelessWidget {
  const CareerCard({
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
      case 'architecture':
        return Icons.architecture_rounded;
      case 'psychology':
        return Icons.psychology_rounded;
      case 'campaign':
        return Icons.campaign_rounded;
      case 'palette':
        return Icons.palette_rounded;
      case 'business':
        return Icons.business_center_rounded;
      case 'calculate':
        return Icons.calculate_rounded;
      case 'article':
        return Icons.article_rounded;
      case 'health':
        return Icons.health_and_safety_rounded;
      case 'construction':
        return Icons.construction_rounded;
      case 'school':
        return Icons.school_rounded;
      case 'local_hospital':
        return Icons.local_hospital_rounded;
      case 'public':
        return Icons.public_rounded;
      case 'biotech':
        return Icons.biotech_rounded;
      case 'flight_takeoff':
        return Icons.flight_takeoff_rounded;
      case 'precision_manufacturing':
        return Icons.precision_manufacturing_rounded;
      case 'pets':
        return Icons.pets_rounded;
      case 'movie':
        return Icons.movie_rounded;
      default:
        return Icons.work_rounded;
    }
  }

  Color _parseColor(String hexColor) {
    final cleanHex = hexColor.replaceAll('#', '');
    return Color(int.parse('FF$cleanHex', radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    final color = _parseColor(career.colorHex);
    

    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: onTap,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  _getIconData(career.iconName),
                  color: color,
                  size: 28,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                career.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 6),
              Text(
                career.area,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.teal,
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Text(
                  career.description,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
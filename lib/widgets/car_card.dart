import 'package:flutter/material.dart';
import '../config/theme.dart';
import '../models/car_model.dart';

class CarCard extends StatelessWidget {
  final CarModel car;
  final bool compact;

  const CarCard({
    super.key,
    required this.car,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: car.isUnlocked
            ? null
            : Border.all(color: AppTheme.textSecondary.withOpacity(0.3)),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: compact ? 2 : 3,
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: ColorFiltered(
                    colorFilter: car.isUnlocked
                        ? const ColorFilter.mode(Colors.transparent, BlendMode.multiply)
                        : const ColorFilter.mode(Colors.grey, BlendMode.saturation),
                    child: Image.network(
                      car.imageUrl,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: AppTheme.surfaceColor,
                        child: const Center(
                          child: Icon(Icons.directions_car, size: 40, color: AppTheme.primaryColor),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: compact ? 1 : 2,
                child: Padding(
                  padding: EdgeInsets.all(compact ? 8 : 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        car.name,
                        style: TextStyle(
                          fontSize: compact ? 12 : 14,
                          fontWeight: FontWeight.w600,
                          color: car.isUnlocked ? AppTheme.textPrimary : AppTheme.textSecondary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (!compact) ...
                        [
                          const SizedBox(height: 8),
                          _buildStatBar('SPD', car.speed, AppTheme.primaryColor),
                          const SizedBox(height: 4),
                          _buildStatBar('ACC', car.acceleration, AppTheme.successColor),
                          const SizedBox(height: 4),
                          _buildStatBar('HND', car.handling, AppTheme.warningColor),
                        ],
                    ],
                  ),
                ),
              ),
            ],
          ),
          if (!car.isUnlocked)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: Icon(Icons.lock, color: AppTheme.textSecondary, size: 32),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStatBar(String label, int value, Color color) {
    return Row(
      children: [
        SizedBox(
          width: 30,
          child: Text(
            label,
            style: const TextStyle(fontSize: 10, color: AppTheme.textSecondary),
          ),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: value / 100,
              backgroundColor: AppTheme.surfaceColor,
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 4,
            ),
          ),
        ),
      ],
    );
  }
}
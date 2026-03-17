import 'package:flutter/material.dart';
import '../config/theme.dart';
import '../models/race_model.dart';

class RaceHistoryItem extends StatelessWidget {
  final RaceModel race;
  final bool showDetails;

  const RaceHistoryItem({
    super.key,
    required this.race,
    this.showDetails = false,
  });

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: race.isWin
            ? Border.all(color: AppTheme.successColor.withOpacity(0.3))
            : null,
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: race.isWin
                  ? AppTheme.successColor.withOpacity(0.2)
                  : AppTheme.surfaceColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: race.isWin
                  ? const Icon(Icons.emoji_events, color: AppTheme.successColor)
                  : Text(
                      '#${race.position}',
                      style: const TextStyle(
                        color: AppTheme.textSecondary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  race.trackName,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.directions_car, color: AppTheme.textSecondary, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      race.carName,
                      style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
                    ),
                    if (showDetails) ...
                      [
                        const SizedBox(width: 12),
                        const Icon(Icons.access_time, color: AppTheme.textSecondary, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          _formatDate(race.date),
                          style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
                        ),
                      ],
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: race.isWin
                      ? AppTheme.successColor.withOpacity(0.2)
                      : AppTheme.surfaceColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  race.time,
                  style: TextStyle(
                    color: race.isWin ? AppTheme.successColor : AppTheme.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                race.isWin ? 'Winner!' : 'Position ${race.position}',
                style: TextStyle(
                  color: race.isWin ? AppTheme.successColor : AppTheme.textSecondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../config/theme.dart';

class LeaderboardItem extends StatelessWidget {
  final int rank;
  final String name;
  final int score;
  final String avatarUrl;
  final bool isCurrentUser;

  const LeaderboardItem({
    super.key,
    required this.rank,
    required this.name,
    required this.score,
    required this.avatarUrl,
    this.isCurrentUser = false,
  });

  Color _getRankColor() {
    switch (rank) {
      case 1:
        return const Color(0xFFFFD700);
      case 2:
        return const Color(0xFFC0C0C0);
      case 3:
        return const Color(0xFFCD7F32);
      default:
        return AppTheme.textSecondary;
    }
  }

  IconData? _getRankIcon() {
    if (rank <= 3) {
      return Icons.emoji_events;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isCurrentUser ? AppTheme.primaryColor.withOpacity(0.15) : AppTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: isCurrentUser ? Border.all(color: AppTheme.primaryColor, width: 2) : null,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: rank <= 3
                ? Icon(_getRankIcon(), color: _getRankColor(), size: 28)
                : Text(
                    '#$rank',
                    style: TextStyle(
                      color: _getRankColor(),
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isCurrentUser ? AppTheme.primaryColor : AppTheme.surfaceColor,
                width: 2,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                avatarUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: AppTheme.surfaceColor,
                  child: const Icon(Icons.person, color: AppTheme.textSecondary),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: isCurrentUser ? AppTheme.primaryColor : AppTheme.textPrimary,
                      ),
                    ),
                    if (isCurrentUser) ...
                      [
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            'You',
                            style: TextStyle(
                              color: AppTheme.backgroundColor,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star, color: AppTheme.primaryColor, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      '$score points',
                      style: const TextStyle(color: AppTheme.textSecondary, fontSize: 14),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (rank <= 3)
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _getRankColor().withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                rank == 1 ? '🥇' : rank == 2 ? '🥈' : '🥉',
                style: const TextStyle(fontSize: 20),
              ),
            ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../config/theme.dart';

class ControlButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final String label;
  final bool isPrimary;
  final bool isDestructive;
  final double size;

  const ControlButton({
    super.key,
    required this.icon,
    this.onPressed,
    required this.label,
    this.isPrimary = false,
    this.isDestructive = false,
    this.size = 56,
  });

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color iconColor;

    if (onPressed == null) {
      backgroundColor = AppTheme.surfaceColor.withOpacity(0.5);
      iconColor = AppTheme.textSecondary.withOpacity(0.5);
    } else if (isPrimary) {
      backgroundColor = AppTheme.primaryColor;
      iconColor = AppTheme.backgroundColor;
    } else if (isDestructive) {
      backgroundColor = AppTheme.errorColor.withOpacity(0.2);
      iconColor = AppTheme.errorColor;
    } else {
      backgroundColor = AppTheme.cardColor;
      iconColor = AppTheme.textPrimary;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTapDown: onPressed != null ? (_) => onPressed!() : null,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(size / 4),
              boxShadow: isPrimary && onPressed != null
                  ? [
                      BoxShadow(
                        color: AppTheme.primaryColor.withOpacity(0.4),
                        blurRadius: 15,
                        spreadRadius: 2,
                      ),
                    ]
                  : null,
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: size * 0.5,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: onPressed != null ? AppTheme.textSecondary : AppTheme.textSecondary.withOpacity(0.5),
          ),
        ),
      ],
    );
  }
}
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class StatusBadge extends StatelessWidget {
  final String label;
  final Color? color;
  final double fontSize;

  const StatusBadge({
    super.key,
    required this.label,
    this.color,
    this.fontSize = 11,
  });

  Color get _color {
    if (color != null) return color!;
    switch (label.toLowerCase()) {
      case 'completed':
      case 'submitted':
      case 'paid':
      case 'present':
      case 'graded':
        return AppColors.success;
      case 'pending':
      case 'upcoming':
        return AppColors.warning;
      case 'late':
      case 'overdue':
      case 'missed':
      case 'absent':
        return AppColors.error;
      case 'easy':
        return AppColors.mint;
      case 'medium':
        return AppColors.amber;
      case 'hard':
        return AppColors.coral;
      default:
        return AppColors.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    final badgeColor = _color;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: badgeColor.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: badgeColor.withOpacity(0.3), width: 1),
      ),
      child: Text(
        label.toUpperCase(),
        style: GoogleFonts.inter(
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
          color: badgeColor,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_card.dart';

class LearningJourneyScreen extends StatelessWidget {
  const LearningJourneyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final milestones = [
      _Milestone('Basics Completed', 'Foundation topics mastered', true, Icons.check_circle, AppColors.mint),
      _Milestone('Kinematics Done', 'Physics module 1 completed', true, Icons.check_circle, AppColors.mint),
      _Milestone('Organic Chemistry', 'Core reactions learned', true, Icons.check_circle, AppColors.mint),
      _Milestone('Calculus Intro', 'Differentiation basics done', true, Icons.check_circle, AppColors.mint),
      _Milestone('Thermodynamics', 'Currently learning...', false, Icons.play_circle_filled, AppColors.primary),
      _Milestone('Electrostatics', 'Upcoming module', false, Icons.lock_outline, AppColors.textLight),
      _Milestone('Integration', 'Upcoming module', false, Icons.lock_outline, AppColors.textLight),
      _Milestone('Waves & Optics', 'Final module', false, Icons.lock_outline, AppColors.textLight),
    ];

    final completedCount = milestones.where((m) => m.isDone).length;
    final progress = completedCount / milestones.length;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Learning Journey',
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Progress Summary
            AnimatedCard(
              index: 0,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.3),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.rocket_launch_rounded, size: 36, color: Colors.white),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Your Progress',
                                  style: GoogleFonts.poppins(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  )),
                              Text(
                                '$completedCount of ${milestones.length} milestones completed',
                                style: GoogleFonts.inter(
                                  fontSize: 13,
                                  color: Colors.white.withOpacity(0.85),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          '${(progress * 100).toStringAsFixed(0)}%',
                          style: GoogleFonts.poppins(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: progress,
                        backgroundColor: Colors.white.withOpacity(0.2),
                        valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                        minHeight: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Milestones Timeline
            ...milestones.asMap().entries.map((entry) {
              final i = entry.key;
              final m = entry.value;
              final isLast = i == milestones.length - 1;
              return AnimatedCard(
                index: i + 1,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Timeline column
                    Column(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: m.isDone
                                ? m.color
                                : m.color.withOpacity(0.15),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: m.color,
                              width: 2,
                            ),
                          ),
                          child: Icon(
                            m.icon,
                            size: 18,
                            color: m.isDone ? Colors.white : m.color,
                          ),
                        ),
                        if (!isLast)
                          Container(
                            width: 3,
                            height: 60,
                            color: m.isDone
                                ? AppColors.mint.withOpacity(0.5)
                                : AppColors.divider,
                          ),
                      ],
                    ),
                    const SizedBox(width: 16),
                    // Content
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: m.icon == Icons.play_circle_filled
                              ? Border.all(color: AppColors.primary.withOpacity(0.3), width: 2)
                              : null,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.03),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(m.title,
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: m.isDone
                                      ? AppColors.textPrimary
                                      : m.icon == Icons.play_circle_filled
                                          ? AppColors.primary
                                          : AppColors.textLight,
                                )),
                            const SizedBox(height: 2),
                            Text(m.subtitle,
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: AppColors.textSecondary,
                                )),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _Milestone {
  final String title;
  final String subtitle;
  final bool isDone;
  final IconData icon;
  final Color color;

  _Milestone(this.title, this.subtitle, this.isDone, this.icon, this.color);
}

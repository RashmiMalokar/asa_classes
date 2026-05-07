import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../widgets/section_header.dart';
import '../widgets/stat_card.dart';
import '../widgets/animated_card.dart';
import '../widgets/status_badge.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final student = MockData.currentStudent;
    final todayClasses = MockData.timetable.where((t) {
      final days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
      return t.day == days[DateTime.now().weekday - 1];
    }).toList();
    final pendingAssignments = MockData.assignments.where((a) => a.status == 'pending').toList();
    final upcomingTests = MockData.tests.where((t) => t.status == 'upcoming').toList();
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ─── Header ───
              AnimatedCard(
                index: 0,
                child: Container(
                  margin: const EdgeInsets.all(20),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.white.withOpacity(0.2),
                        child: Text(
                          student.name.substring(0, 1),
                          style: GoogleFonts.poppins(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Hello, ${student.name.split(' ')[0]}!',
                              style: GoogleFonts.poppins(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              student.batch,
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                color: Colors.white.withOpacity(0.85),
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.pushNamed(context, '/announcements'),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Badge(
                            smallSize: 8,
                            child: Icon(Icons.notifications_outlined,
                                color: Colors.white, size: 22),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ─── Quick Stats Grid ───
              AnimatedCard(
                index: 1,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: GridView.count(
                    crossAxisCount: size.width > 600 ? 4 : 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: 1.1,
                    children: [
                      StatCard(
                        icon: Icons.check_circle_outline,
                        value: '${MockData.attendancePercentage.toStringAsFixed(0)}%',
                        label: 'Attendance',
                        color: AppColors.mint,
                        onTap: () => Navigator.pushNamed(context, '/attendance'),
                      ),
                      StatCard(
                        icon: Icons.assignment_outlined,
                        value: '${pendingAssignments.length}',
                        label: 'Pending Tasks',
                        color: AppColors.coral,
                        onTap: () => Navigator.pushNamed(context, '/assignments'),
                      ),
                      StatCard(
                        icon: Icons.quiz_outlined,
                        value: '${upcomingTests.length}',
                        label: 'Upcoming Tests',
                        color: AppColors.skyBlue,
                        onTap: () => Navigator.pushNamed(context, '/tests'),
                      ),
                      StatCard(
                        icon: Icons.payments_outlined,
                        value: '₹${MockData.totalFeesDue.toStringAsFixed(0)}',
                        label: 'Fees Due',
                        color: AppColors.orange,
                        onTap: () => Navigator.pushNamed(context, '/fees'),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // ─── Quick Actions ───
              AnimatedCard(
                index: 2,
                child: Column(
                  children: [
                    SectionHeader(title: 'Quick Actions', icon: Icons.flash_on),
                    SizedBox(
                      height: 90,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        children: [
                          _QuickActionChip(
                            icon: Icons.route,
                            label: 'Study Plan',
                            color: AppColors.primary,
                            onTap: () => Navigator.pushNamed(context, '/studyPlan'),
                          ),
                          _QuickActionChip(
                            icon: Icons.timer,
                            label: 'Focus Mode',
                            color: AppColors.coral,
                            onTap: () => Navigator.pushNamed(context, '/focusMode'),
                          ),
                          _QuickActionChip(
                            icon: Icons.emoji_events,
                            label: 'Badges',
                            color: AppColors.amber,
                            onTap: () => Navigator.pushNamed(context, '/achievements'),
                          ),
                          _QuickActionChip(
                            icon: Icons.style,
                            label: 'Revision',
                            color: AppColors.secondary,
                            onTap: () => Navigator.pushNamed(context, '/revision'),
                          ),
                          _QuickActionChip(
                            icon: Icons.trending_up,
                            label: 'Journey',
                            color: AppColors.mint,
                            onTap: () => Navigator.pushNamed(context, '/learningJourney'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // ─── Today's Classes ───
              AnimatedCard(
                index: 3,
                child: Column(
                  children: [
                    SectionHeader(
                      title: "Today's Classes",
                      icon: Icons.calendar_today,
                      onSeeAll: () => Navigator.pushNamed(context, '/timetable'),
                    ),
                    if (todayClasses.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              const Icon(Icons.weekend, size: 40, color: AppColors.textLight),
                              const SizedBox(height: 8),
                              Text('No classes today!',
                                  style: GoogleFonts.poppins(
                                      fontSize: 14, color: AppColors.textSecondary)),
                              Text('Enjoy your day off!',
                                  style: GoogleFonts.inter(
                                      fontSize: 12, color: AppColors.textLight)),
                            ],
                          ),
                        ),
                      )
                    else
                      SizedBox(
                        height: 130,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: todayClasses.length,
                          itemBuilder: (context, index) {
                            final cls = todayClasses[index];
                            return Container(
                              width: 180,
                              margin: const EdgeInsets.only(right: 12, bottom: 4),
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: cls.color.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: cls.color.withOpacity(0.2),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        width: 8,
                                        height: 8,
                                        decoration: BoxDecoration(
                                          color: cls.color,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          cls.subject,
                                          style: GoogleFonts.poppins(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: cls.color,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Spacer(),
                                  Text(
                                    '${cls.startTime} - ${cls.endTime}',
                                    style: GoogleFonts.inter(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    cls.teacher,
                                    style: GoogleFonts.inter(
                                      fontSize: 11,
                                      color: AppColors.textSecondary,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    cls.room,
                                    style: GoogleFonts.inter(
                                      fontSize: 11,
                                      color: AppColors.textLight,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 4),

              // ─── Attendance & Fees Row ───
              AnimatedCard(
                index: 4,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      // Attendance Card
                      Expanded(
                        child: GestureDetector(
                          onTap: () => Navigator.pushNamed(context, '/attendance'),
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.04),
                                  blurRadius: 10,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                CircularPercentIndicator(
                                  radius: 40,
                                  lineWidth: 8,
                                  percent: MockData.attendancePercentage / 100,
                                  center: Text(
                                    '${MockData.attendancePercentage.toStringAsFixed(0)}%',
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.mint,
                                    ),
                                  ),
                                  progressColor: AppColors.mint,
                                  backgroundColor: AppColors.mint.withOpacity(0.15),
                                  circularStrokeCap: CircularStrokeCap.round,
                                ),
                                const SizedBox(height: 8),
                                Text('Attendance',
                                    style: GoogleFonts.inter(
                                        fontSize: 12, color: AppColors.textSecondary)),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Fees Card
                      Expanded(
                        child: GestureDetector(
                          onTap: () => Navigator.pushNamed(context, '/fees'),
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.04),
                                  blurRadius: 10,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: MockData.totalFeesDue > 0
                                        ? AppColors.coral.withOpacity(0.1)
                                        : AppColors.mint.withOpacity(0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    MockData.totalFeesDue > 0
                                        ? Icons.warning_amber_rounded
                                        : Icons.check_circle,
                                    color: MockData.totalFeesDue > 0
                                        ? AppColors.coral
                                        : AppColors.mint,
                                    size: 32,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '₹${MockData.totalFeesDue.toStringAsFixed(0)}',
                                  style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: MockData.totalFeesDue > 0
                                        ? AppColors.coral
                                        : AppColors.mint,
                                  ),
                                ),
                                Text('Fees Due',
                                    style: GoogleFonts.inter(
                                        fontSize: 12, color: AppColors.textSecondary)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // ─── Upcoming Tests ───
              AnimatedCard(
                index: 5,
                child: Column(
                  children: [
                    SectionHeader(
                      title: 'Upcoming Tests',
                      icon: Icons.quiz,
                      onSeeAll: () => Navigator.pushNamed(context, '/tests'),
                    ),
                    ...upcomingTests.take(2).map((test) => Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.03),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: AppColors.skyBlue.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(Icons.edit_note,
                                      color: AppColors.skyBlue, size: 22),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(test.title,
                                          style: GoogleFonts.poppins(
                                              fontSize: 13, fontWeight: FontWeight.w600)),
                                      Text('${test.date} • ${test.duration}',
                                          style: GoogleFonts.inter(
                                              fontSize: 11, color: AppColors.textSecondary)),
                                    ],
                                  ),
                                ),
                                StatusBadge(label: test.status),
                              ],
                            ),
                          ),
                        )),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              // ─── Recent Announcements ───
              AnimatedCard(
                index: 6,
                child: Column(
                  children: [
                    SectionHeader(
                      title: 'Announcements',
                      icon: Icons.campaign,
                      onSeeAll: () => Navigator.pushNamed(context, '/announcements'),
                    ),
                    ...MockData.announcements.take(2).map((a) => Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 4,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: a.priority == 'high'
                                        ? AppColors.coral
                                        : a.priority == 'medium'
                                            ? AppColors.amber
                                            : AppColors.mint,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(a.title,
                                          style: GoogleFonts.poppins(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                          )),
                                      const SizedBox(height: 2),
                                      Text(
                                        a.message,
                                        style: GoogleFonts.inter(
                                            fontSize: 11,
                                            color: AppColors.textSecondary),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              // ─── Motivational Quote ───
              AnimatedCard(
                index: 7,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFFF3E0), Color(0xFFFFE0B2)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.lightbulb_rounded, size: 28, color: AppColors.amber),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            MockData.todayQuote,
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              fontStyle: FontStyle.italic,
                              color: AppColors.textPrimary,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickActionChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback? onTap;

  const _QuickActionChip({
    required this.icon,
    required this.label,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 78,
        margin: const EdgeInsets.only(right: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: color, size: 26),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

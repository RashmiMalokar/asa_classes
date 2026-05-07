import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../widgets/animated_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final student = MockData.currentStudent;
    final completedTests = MockData.tests.where((t) => t.status == 'completed').length;
    final submittedAssignments =
        MockData.assignments.where((a) => a.status != 'pending').length;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              // Header with gradient
              AnimatedCard(
                index: 0,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
                  decoration: const BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'My Profile',
                            style: GoogleFonts.poppins(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pushNamed(context, '/settings'),
                            icon: const Icon(Icons.settings_outlined,
                                color: Colors.white),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      CircleAvatar(
                        radius: 45,
                        backgroundColor: Colors.white.withOpacity(0.2),
                        child: Text(
                          student.name.substring(0, 1),
                          style: GoogleFonts.poppins(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        student.name,
                        style: GoogleFonts.poppins(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        student.batch,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.85),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Roll: ${student.rollNumber}',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: Colors.white.withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Stats Row
              AnimatedCard(
                index: 1,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 15,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              CircularPercentIndicator(
                                radius: 30,
                                lineWidth: 6,
                                percent: MockData.attendancePercentage / 100,
                                center: Text(
                                  '${MockData.attendancePercentage.toStringAsFixed(0)}%',
                                  style: GoogleFonts.poppins(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.mint,
                                  ),
                                ),
                                progressColor: AppColors.mint,
                                backgroundColor: AppColors.mint.withOpacity(0.15),
                                circularStrokeCap: CircularStrokeCap.round,
                              ),
                              const SizedBox(height: 6),
                              Text('Attendance',
                                  style: GoogleFonts.inter(
                                      fontSize: 11, color: AppColors.textSecondary)),
                            ],
                          ),
                        ),
                        Container(width: 1, height: 50, color: AppColors.divider),
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                '$completedTests',
                                style: GoogleFonts.poppins(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.skyBlue,
                                ),
                              ),
                              Text('Tests Taken',
                                  style: GoogleFonts.inter(
                                      fontSize: 11, color: AppColors.textSecondary)),
                            ],
                          ),
                        ),
                        Container(width: 1, height: 50, color: AppColors.divider),
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                '$submittedAssignments',
                                style: GoogleFonts.poppins(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.coral,
                                ),
                              ),
                              Text('Assignments',
                                  style: GoogleFonts.inter(
                                      fontSize: 11, color: AppColors.textSecondary)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Details Section
              AnimatedCard(
                index: 2,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Personal Details',
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            )),
                        const SizedBox(height: 16),
                        _DetailRow(icon: Icons.email_outlined, label: 'Email', value: student.email),
                        _DetailRow(icon: Icons.phone_outlined, label: 'Phone', value: student.phone),
                        _DetailRow(icon: Icons.person_outline, label: 'Parent', value: student.parentName),
                        _DetailRow(icon: Icons.location_on_outlined, label: 'Address', value: student.address),
                        _DetailRow(icon: Icons.calendar_today_outlined, label: 'Enrolled', value: student.enrollmentDate),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Quick Links
              AnimatedCard(
                index: 3,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        _QuickLink(
                          icon: Icons.school,
                          title: 'My Batches',
                          color: AppColors.primary,
                          onTap: () => Navigator.pushNamed(context, '/batches'),
                        ),
                        const Divider(height: 1),
                        _QuickLink(
                          icon: Icons.trending_up,
                          title: 'Learning Journey',
                          color: AppColors.mint,
                          onTap: () => Navigator.pushNamed(context, '/learningJourney'),
                        ),
                        const Divider(height: 1),
                        _QuickLink(
                          icon: Icons.emoji_events,
                          title: 'My Achievements',
                          color: AppColors.amber,
                          onTap: () => Navigator.pushNamed(context, '/achievements'),
                        ),
                        const Divider(height: 1),
                        _QuickLink(
                          icon: Icons.settings,
                          title: 'Settings',
                          color: AppColors.textSecondary,
                          onTap: () => Navigator.pushNamed(context, '/settings'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.primary),
          const SizedBox(width: 12),
          SizedBox(
            width: 70,
            child: Text(label,
                style: GoogleFonts.inter(fontSize: 12, color: AppColors.textLight)),
          ),
          Expanded(
            child: Text(value,
                style: GoogleFonts.inter(fontSize: 13, color: AppColors.textPrimary)),
          ),
        ],
      ),
    );
  }
}

class _QuickLink extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final VoidCallback? onTap;

  const _QuickLink({required this.icon, required this.title, required this.color, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(title, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.chevron_right, color: AppColors.textLight),
      contentPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
    );
  }
}

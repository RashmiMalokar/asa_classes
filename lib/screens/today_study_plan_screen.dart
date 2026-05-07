import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_card.dart';

class TodayStudyPlanScreen extends StatefulWidget {
  const TodayStudyPlanScreen({super.key});

  @override
  State<TodayStudyPlanScreen> createState() => _TodayStudyPlanScreenState();
}

class _TodayStudyPlanScreenState extends State<TodayStudyPlanScreen> {
  final List<_StudyTask> _tasks = [
    _StudyTask('Revise Kinematics Formulas', 'Physics', 30, AppColors.primary, true),
    _StudyTask('Solve Integration Problems', 'Mathematics', 45, AppColors.secondary, true),
    _StudyTask('Organic Chemistry - Named Reactions', 'Chemistry', 40, AppColors.coral, false),
    _StudyTask('Watch Thermodynamics Video', 'Physics', 30, AppColors.skyBlue, false),
    _StudyTask('Practice Trigonometry', 'Mathematics', 35, AppColors.mint, false),
    _StudyTask('Review Today\'s Class Notes', 'All', 20, AppColors.amber, false),
  ];

  double get _progress {
    final done = _tasks.where((t) => t.isDone).length;
    return done / _tasks.length;
  }

  int get _totalMinutes => _tasks.fold(0, (sum, t) => sum + t.minutes);
  int get _completedMinutes =>
      _tasks.where((t) => t.isDone).fold(0, (sum, t) => sum + t.minutes);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text("Today's Study Plan",
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Progress Card
            AnimatedCard(
              index: 0,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF667eea).withOpacity(0.3),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.auto_stories_rounded, size: 32, color: Colors.white),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Today's Progress",
                                  style: GoogleFonts.poppins(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  )),
                              Text(
                                '$_completedMinutes of $_totalMinutes minutes',
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: Colors.white.withOpacity(0.8),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          '${(_progress * 100).toStringAsFixed(0)}%',
                          style: GoogleFonts.poppins(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: _progress,
                        backgroundColor: Colors.white.withOpacity(0.2),
                        valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                        minHeight: 8,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Tasks
            ...List.generate(_tasks.length, (index) {
              final task = _tasks[index];
              return AnimatedCard(
                index: index + 1,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: task.isDone
                        ? Border.all(color: AppColors.mint.withOpacity(0.3))
                        : null,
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
                      GestureDetector(
                        onTap: () {
                          setState(() => task.isDone = !task.isDone);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: task.isDone
                                ? AppColors.mint
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: task.isDone
                                  ? AppColors.mint
                                  : AppColors.textLight,
                              width: 2,
                            ),
                          ),
                          child: task.isDone
                              ? const Icon(Icons.check, size: 18, color: Colors.white)
                              : null,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Container(
                        width: 4,
                        height: 40,
                        decoration: BoxDecoration(
                          color: task.color,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              task.title,
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                decoration: task.isDone
                                    ? TextDecoration.lineThrough
                                    : null,
                                color: task.isDone
                                    ? AppColors.textLight
                                    : AppColors.textPrimary,
                              ),
                            ),
                            Row(
                              children: [
                                Text(task.subject,
                                    style: GoogleFonts.inter(
                                        fontSize: 11, color: AppColors.textSecondary)),
                                const SizedBox(width: 8),
                                Icon(Icons.timer_outlined,
                                    size: 12, color: AppColors.textLight),
                                const SizedBox(width: 2),
                                Text('${task.minutes} min',
                                    style: GoogleFonts.inter(
                                        fontSize: 11, color: AppColors.textLight)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: 16),
            // Motivational footer
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.amber.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(Icons.fitness_center_rounded, size: 28, color: AppColors.amber),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Keep going! Consistency is the key to success.',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontStyle: FontStyle.italic,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StudyTask {
  final String title;
  final String subject;
  final int minutes;
  final Color color;
  bool isDone;

  _StudyTask(this.title, this.subject, this.minutes, this.color, this.isDone);
}

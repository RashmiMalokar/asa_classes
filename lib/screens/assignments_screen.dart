import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../widgets/animated_card.dart';
import '../widgets/status_badge.dart';

class AssignmentsScreen extends StatefulWidget {
  const AssignmentsScreen({super.key});

  @override
  State<AssignmentsScreen> createState() => _AssignmentsScreenState();
}

class _AssignmentsScreenState extends State<AssignmentsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List _filterAssignments(String filter) {
    if (filter == 'All') return MockData.assignments;
    return MockData.assignments.where((a) => a.status == filter.toLowerCase()).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Assignments',
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        backgroundColor: Colors.white,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textLight,
          indicatorColor: AppColors.primary,
          indicatorWeight: 3,
          tabAlignment: TabAlignment.start,
          labelStyle: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600),
          tabs: const [
            Tab(text: 'All'),
            Tab(text: 'Pending'),
            Tab(text: 'Submitted'),
            Tab(text: 'Graded'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: ['All', 'Pending', 'Submitted', 'Graded'].map((filter) {
          final list = _filterAssignments(filter);
          if (list.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.assignment_outlined, size: 56,
                      color: AppColors.textLight.withOpacity(0.5)),
                  const SizedBox(height: 12),
                  Text('No assignments',
                      style: GoogleFonts.poppins(
                          fontSize: 16, color: AppColors.textSecondary)),
                ],
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: list.length,
            itemBuilder: (context, index) {
              final assignment = list[index];
              return AnimatedCard(
                index: index,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(assignment.title,
                                style: GoogleFonts.poppins(
                                    fontSize: 15, fontWeight: FontWeight.w600)),
                          ),
                          StatusBadge(label: assignment.status),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        assignment.description,
                        style: GoogleFonts.inter(
                            fontSize: 12, color: AppColors.textSecondary),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(Icons.book_outlined, size: 14, color: AppColors.textLight),
                          const SizedBox(width: 4),
                          Text(assignment.subject,
                              style: GoogleFonts.inter(
                                  fontSize: 11, color: AppColors.textSecondary)),
                          const SizedBox(width: 16),
                          Icon(Icons.calendar_today, size: 14, color: AppColors.textLight),
                          const SizedBox(width: 4),
                          Text('Due: ${assignment.dueDate}',
                              style: GoogleFonts.inter(
                                  fontSize: 11, color: AppColors.textSecondary)),
                          if (assignment.marks != null) ...[
                            const Spacer(),
                            Text(
                              '${assignment.marks}/${assignment.totalMarks}',
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: AppColors.mint,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        }).toList(),
      ),
    );
  }
}

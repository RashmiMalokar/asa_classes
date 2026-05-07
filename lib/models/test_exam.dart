class TestExam {
  final String id;
  final String title;
  final String subject;
  final String date;
  final String duration;
  final int totalMarks;
  final int? obtainedMarks;
  final String status; // upcoming, completed, missed

  const TestExam({
    required this.id,
    required this.title,
    required this.subject,
    required this.date,
    required this.duration,
    required this.totalMarks,
    this.obtainedMarks,
    required this.status,
  });
}

class Assignment {
  final String id;
  final String title;
  final String subject;
  final String dueDate;
  final String status; // pending, submitted, late, graded
  final String description;
  final int? marks;
  final int? totalMarks;

  const Assignment({
    required this.id,
    required this.title,
    required this.subject,
    required this.dueDate,
    required this.status,
    required this.description,
    this.marks,
    this.totalMarks,
  });
}

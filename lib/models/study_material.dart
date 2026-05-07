class StudyMaterial {
  final String id;
  final String title;
  final String subject;
  final String type; // PDF, Video, Notes
  final String date;
  final String size;
  final String description;

  const StudyMaterial({
    required this.id,
    required this.title,
    required this.subject,
    required this.type,
    required this.date,
    required this.size,
    required this.description,
  });
}

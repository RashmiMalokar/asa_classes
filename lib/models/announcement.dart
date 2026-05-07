class Announcement {
  final String id;
  final String title;
  final String message;
  final String date;
  final String priority; // high, medium, low
  final String author;

  const Announcement({
    required this.id,
    required this.title,
    required this.message,
    required this.date,
    required this.priority,
    required this.author,
  });
}

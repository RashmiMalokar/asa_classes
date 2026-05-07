class RevisionCard {
  final String id;
  final String subject;
  final String question;
  final String answer;
  final String difficulty; // easy, medium, hard

  const RevisionCard({
    required this.id,
    required this.subject,
    required this.question,
    required this.answer,
    required this.difficulty,
  });
}

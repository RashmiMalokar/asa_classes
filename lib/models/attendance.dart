class AttendanceRecord {
  final DateTime date;
  final String status; // present, absent, late, holiday
  final String subject;

  const AttendanceRecord({
    required this.date,
    required this.status,
    required this.subject,
  });
}

import 'package:flutter/material.dart';

class TimetableEntry {
  final String id;
  final String subject;
  final String teacher;
  final String startTime;
  final String endTime;
  final String day;
  final String room;
  final Color color;

  const TimetableEntry({
    required this.id,
    required this.subject,
    required this.teacher,
    required this.startTime,
    required this.endTime,
    required this.day,
    required this.room,
    required this.color,
  });
}

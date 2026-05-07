import 'package:flutter/material.dart';

class Batch {
  final String id;
  final String name;
  final String subject;
  final String teacher;
  final String timings;
  final List<String> days;
  final int studentCount;
  final Color color;

  const Batch({
    required this.id,
    required this.name,
    required this.subject,
    required this.teacher,
    required this.timings,
    required this.days,
    required this.studentCount,
    required this.color,
  });
}

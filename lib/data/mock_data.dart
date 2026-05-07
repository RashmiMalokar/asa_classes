import 'package:flutter/material.dart';
import '../models/student.dart';
import '../models/batch.dart';
import '../models/timetable_entry.dart';
import '../models/study_material.dart';
import '../models/test_exam.dart';
import '../models/assignment.dart';
import '../models/announcement.dart';
import '../models/attendance.dart';
import '../models/fee.dart';
import '../models/chat_message.dart';
import '../models/achievement.dart';
import '../models/revision_card.dart';
import '../theme/app_theme.dart';

class MockData {
  // ── Student Profile ──
  static const Student currentStudent = Student(
    id: 'STU001',
    name: 'Aarav Sharma',
    email: 'aarav.sharma@email.com',
    phone: '+91 98765 43210',
    batch: 'JEE Advanced 2026',
    profileImage: '',
    enrollmentDate: '15 June 2025',
    rollNumber: 'ASA-2025-042',
    parentName: 'Mr. Rajesh Sharma',
    address: '12, MG Road, Pune, Maharashtra',
  );

  // ── Batches ──
  static const List<Batch> batches = [
    Batch(
      id: 'B001',
      name: 'JEE Advanced 2026',
      subject: 'Physics + Chemistry + Maths',
      teacher: 'Multiple Faculty',
      timings: '8:00 AM - 12:00 PM',
      days: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'],
      studentCount: 45,
      color: AppColors.primary,
    ),
    Batch(
      id: 'B002',
      name: 'Physics Crash Course',
      subject: 'Physics',
      teacher: 'Dr. Amit Verma',
      timings: '2:00 PM - 4:00 PM',
      days: ['Mon', 'Wed', 'Fri'],
      studentCount: 30,
      color: AppColors.coral,
    ),
    Batch(
      id: 'B003',
      name: 'Maths Problem Solving',
      subject: 'Mathematics',
      teacher: 'Prof. Sunita Iyer',
      timings: '4:30 PM - 6:30 PM',
      days: ['Tue', 'Thu', 'Sat'],
      studentCount: 25,
      color: AppColors.secondary,
    ),
    Batch(
      id: 'B004',
      name: 'Chemistry Lab + Theory',
      subject: 'Chemistry',
      teacher: 'Dr. Priya Nair',
      timings: '10:00 AM - 12:00 PM',
      days: ['Mon', 'Wed', 'Fri'],
      studentCount: 35,
      color: AppColors.mint,
    ),
  ];

  // ── Timetable ──
  static final List<TimetableEntry> timetable = [
    // Monday
    TimetableEntry(id: 'T01', subject: 'Physics', teacher: 'Dr. Amit Verma', startTime: '8:00 AM', endTime: '9:30 AM', day: 'Monday', room: 'Room 101', color: AppColors.primary),
    TimetableEntry(id: 'T02', subject: 'Chemistry', teacher: 'Dr. Priya Nair', startTime: '9:45 AM', endTime: '11:15 AM', day: 'Monday', room: 'Lab 3', color: AppColors.coral),
    TimetableEntry(id: 'T03', subject: 'Mathematics', teacher: 'Prof. Sunita Iyer', startTime: '11:30 AM', endTime: '1:00 PM', day: 'Monday', room: 'Room 205', color: AppColors.secondary),
    // Tuesday
    TimetableEntry(id: 'T04', subject: 'Mathematics', teacher: 'Prof. Sunita Iyer', startTime: '8:00 AM', endTime: '9:30 AM', day: 'Tuesday', room: 'Room 205', color: AppColors.secondary),
    TimetableEntry(id: 'T05', subject: 'Physics', teacher: 'Dr. Amit Verma', startTime: '9:45 AM', endTime: '11:15 AM', day: 'Tuesday', room: 'Room 101', color: AppColors.primary),
    TimetableEntry(id: 'T06', subject: 'English', teacher: 'Ms. Rekha Singh', startTime: '11:30 AM', endTime: '12:30 PM', day: 'Tuesday', room: 'Room 108', color: AppColors.amber),
    // Wednesday
    TimetableEntry(id: 'T07', subject: 'Chemistry', teacher: 'Dr. Priya Nair', startTime: '8:00 AM', endTime: '9:30 AM', day: 'Wednesday', room: 'Lab 3', color: AppColors.coral),
    TimetableEntry(id: 'T08', subject: 'Physics', teacher: 'Dr. Amit Verma', startTime: '9:45 AM', endTime: '11:15 AM', day: 'Wednesday', room: 'Room 101', color: AppColors.primary),
    TimetableEntry(id: 'T09', subject: 'Mathematics', teacher: 'Prof. Sunita Iyer', startTime: '11:30 AM', endTime: '1:00 PM', day: 'Wednesday', room: 'Room 205', color: AppColors.secondary),
    // Thursday
    TimetableEntry(id: 'T10', subject: 'Physics', teacher: 'Dr. Amit Verma', startTime: '8:00 AM', endTime: '9:30 AM', day: 'Thursday', room: 'Room 101', color: AppColors.primary),
    TimetableEntry(id: 'T11', subject: 'Chemistry', teacher: 'Dr. Priya Nair', startTime: '9:45 AM', endTime: '11:15 AM', day: 'Thursday', room: 'Lab 3', color: AppColors.coral),
    TimetableEntry(id: 'T12', subject: 'Doubt Clearing', teacher: 'All Faculty', startTime: '2:00 PM', endTime: '4:00 PM', day: 'Thursday', room: 'Room 301', color: AppColors.mint),
    // Friday
    TimetableEntry(id: 'T13', subject: 'Mathematics', teacher: 'Prof. Sunita Iyer', startTime: '8:00 AM', endTime: '9:30 AM', day: 'Friday', room: 'Room 205', color: AppColors.secondary),
    TimetableEntry(id: 'T14', subject: 'Physics Lab', teacher: 'Dr. Amit Verma', startTime: '9:45 AM', endTime: '11:15 AM', day: 'Friday', room: 'Lab 1', color: AppColors.skyBlue),
    TimetableEntry(id: 'T15', subject: 'Test Prep', teacher: 'All Faculty', startTime: '11:30 AM', endTime: '1:00 PM', day: 'Friday', room: 'Room 101', color: AppColors.orange),
    // Saturday
    TimetableEntry(id: 'T16', subject: 'Weekly Test', teacher: 'All Faculty', startTime: '9:00 AM', endTime: '12:00 PM', day: 'Saturday', room: 'Exam Hall', color: AppColors.pink),
    TimetableEntry(id: 'T17', subject: 'Doubt Clearing', teacher: 'All Faculty', startTime: '2:00 PM', endTime: '4:00 PM', day: 'Saturday', room: 'Room 301', color: AppColors.mint),
  ];

  // ── Study Materials ──
  static const List<StudyMaterial> studyMaterials = [
    StudyMaterial(id: 'SM01', title: 'Kinematics - Complete Notes', subject: 'Physics', type: 'PDF', date: '25 Apr 2026', size: '2.4 MB', description: 'Comprehensive notes covering 1D and 2D kinematics'),
    StudyMaterial(id: 'SM02', title: 'Organic Chemistry Reactions', subject: 'Chemistry', type: 'PDF', date: '24 Apr 2026', size: '3.1 MB', description: 'All important reaction mechanisms for JEE'),
    StudyMaterial(id: 'SM03', title: 'Calculus Video Lecture', subject: 'Mathematics', type: 'Video', date: '23 Apr 2026', size: '156 MB', description: 'Differentiation and integration techniques'),
    StudyMaterial(id: 'SM04', title: 'Thermodynamics Formulas', subject: 'Physics', type: 'Notes', date: '22 Apr 2026', size: '800 KB', description: 'Quick formula sheet for thermodynamics'),
    StudyMaterial(id: 'SM05', title: 'Electrostatics Problems', subject: 'Physics', type: 'PDF', date: '20 Apr 2026', size: '1.8 MB', description: '100+ solved problems on electrostatics'),
    StudyMaterial(id: 'SM06', title: 'Trigonometry Basics', subject: 'Mathematics', type: 'Video', date: '18 Apr 2026', size: '210 MB', description: 'Foundation-level trigonometry concepts'),
  ];

  // ── Tests / Exams ──
  static const List<TestExam> tests = [
    TestExam(id: 'TE01', title: 'Weekly Test - Physics', subject: 'Physics', date: '3 May 2026', duration: '90 min', totalMarks: 100, status: 'upcoming'),
    TestExam(id: 'TE02', title: 'Unit Test - Organic Chemistry', subject: 'Chemistry', date: '5 May 2026', duration: '60 min', totalMarks: 50, status: 'upcoming'),
    TestExam(id: 'TE03', title: 'Full Mock Test #4', subject: 'All Subjects', date: '10 May 2026', duration: '180 min', totalMarks: 300, status: 'upcoming'),
    TestExam(id: 'TE04', title: 'Weekly Test - Maths', subject: 'Mathematics', date: '26 Apr 2026', duration: '90 min', totalMarks: 100, obtainedMarks: 82, status: 'completed'),
    TestExam(id: 'TE05', title: 'Full Mock Test #3', subject: 'All Subjects', date: '19 Apr 2026', duration: '180 min', totalMarks: 300, obtainedMarks: 234, status: 'completed'),
  ];

  // ── Assignments ──
  static const List<Assignment> assignments = [
    Assignment(id: 'A01', title: 'Kinematics Problem Set', subject: 'Physics', dueDate: '1 May 2026', status: 'pending', description: 'Solve problems 1-20 from HC Verma Chapter 3'),
    Assignment(id: 'A02', title: 'Chemical Bonding Worksheet', subject: 'Chemistry', dueDate: '2 May 2026', status: 'pending', description: 'Complete the worksheet on ionic and covalent bonding'),
    Assignment(id: 'A03', title: 'Integration Practice', subject: 'Mathematics', dueDate: '30 Apr 2026', status: 'submitted', description: 'Practice questions on definite integrals'),
    Assignment(id: 'A04', title: 'Thermodynamics Report', subject: 'Physics', dueDate: '25 Apr 2026', status: 'graded', description: 'Write a brief report on entropy and enthalpy', marks: 18, totalMarks: 20),
    Assignment(id: 'A05', title: 'Quadratic Equations', subject: 'Mathematics', dueDate: '20 Apr 2026', status: 'late', description: 'Complete exercise 2.3 and 2.4'),
  ];

  // ── Announcements ──
  static const List<Announcement> announcements = [
    Announcement(id: 'AN01', title: 'Holiday Notice', message: 'The institute will remain closed on 1st May 2026 on account of Maharashtra Day. Classes will resume from 2nd May.', date: '28 Apr 2026', priority: 'high', author: 'Admin Office'),
    Announcement(id: 'AN02', title: 'Mock Test Schedule Updated', message: 'Full Mock Test #4 has been rescheduled to 10th May. Please check the updated timetable in the app.', date: '27 Apr 2026', priority: 'medium', author: 'Exam Cell'),
    Announcement(id: 'AN03', title: 'New Study Material Uploaded', message: 'Kinematics complete notes and Organic Chemistry reaction mechanisms have been uploaded. Access them from the Study Materials section.', date: '25 Apr 2026', priority: 'low', author: 'Dr. Amit Verma'),
    Announcement(id: 'AN04', title: 'Fee Payment Reminder', message: 'Last date for Term 2 fee payment is 15th May 2026. Late payment will attract a fine of ₹500.', date: '24 Apr 2026', priority: 'high', author: 'Accounts Dept'),
    Announcement(id: 'AN05', title: 'Science Exhibition', message: 'Annual Science Exhibition will be held on 20th May. Students interested in participating should register by 5th May at the front desk.', date: '22 Apr 2026', priority: 'medium', author: 'Dr. Priya Nair'),
  ];

  // ── Attendance (last 30 days) ──
  static List<AttendanceRecord> get attendance {
    final now = DateTime.now();
    final List<AttendanceRecord> records = [];
    final subjects = ['Physics', 'Chemistry', 'Mathematics', 'Physics', 'Chemistry', 'Mathematics'];
    final statuses = ['present', 'present', 'present', 'present', 'absent', 'present', 'late', 'present', 'present', 'present'];

    for (int i = 0; i < 30; i++) {
      final date = now.subtract(Duration(days: i));
      if (date.weekday == DateTime.sunday) continue;
      records.add(AttendanceRecord(
        date: date,
        status: statuses[i % statuses.length],
        subject: subjects[i % subjects.length],
      ));
    }
    return records;
  }

  static double get attendancePercentage {
    final records = attendance;
    if (records.isEmpty) return 0;
    final present = records.where((r) => r.status == 'present' || r.status == 'late').length;
    return (present / records.length) * 100;
  }

  // ── Fees ──
  static const List<Fee> fees = [
    Fee(id: 'F01', title: 'Term 1 Tuition Fee', amount: 25000, dueDate: '15 Jan 2026', status: 'paid', paidDate: '10 Jan 2026', transactionId: 'TXN20260110001'),
    Fee(id: 'F02', title: 'Term 2 Tuition Fee', amount: 25000, dueDate: '15 May 2026', status: 'pending'),
    Fee(id: 'F03', title: 'Lab Fee', amount: 5000, dueDate: '15 Jan 2026', status: 'paid', paidDate: '12 Jan 2026', transactionId: 'TXN20260112002'),
    Fee(id: 'F04', title: 'Study Material Fee', amount: 3000, dueDate: '1 Apr 2026', status: 'overdue'),
  ];

  static double get totalFeesDue {
    return fees.where((f) => f.status != 'paid').fold(0, (sum, f) => sum + f.amount);
  }

  // ── Chat Messages ──
  static const List<ChatMessage> chatMessages = [
    ChatMessage(id: 'C01', sender: 'Dr. Amit Verma', message: 'Good morning class! Today we will cover Electrostatics.', time: '8:00 AM', isMe: false, isRead: true),
    ChatMessage(id: 'C02', sender: 'Aarav', message: 'Good morning sir! Looking forward to it.', time: '8:02 AM', isMe: true, isRead: true),
    ChatMessage(id: 'C03', sender: 'Dr. Amit Verma', message: 'Please make sure you have completed the kinematics assignment before class.', time: '8:05 AM', isMe: false, isRead: true),
    ChatMessage(id: 'C04', sender: 'Aarav', message: 'Yes sir, I submitted it yesterday!', time: '8:07 AM', isMe: true, isRead: true),
    ChatMessage(id: 'C05', sender: 'Dr. Amit Verma', message: 'Great job! I saw your submission. Very well done on the projectile motion problems.', time: '8:10 AM', isMe: false, isRead: true),
    ChatMessage(id: 'C06', sender: 'Aarav', message: 'Thank you sir! I had some doubts about the relative motion section though.', time: '8:12 AM', isMe: true, isRead: true),
    ChatMessage(id: 'C07', sender: 'Dr. Amit Verma', message: 'We can discuss that during the doubt clearing session on Thursday. Note down your specific questions.', time: '8:15 AM', isMe: false, isRead: true),
    ChatMessage(id: 'C08', sender: 'Aarav', message: 'Sure sir, I will prepare my questions. Thanks!', time: '8:17 AM', isMe: true, isRead: true),
    ChatMessage(id: 'C09', sender: 'Dr. Amit Verma', message: 'Also, I have uploaded new study material on electrostatics. Check the Study Materials section.', time: '9:30 AM', isMe: false, isRead: false),
    ChatMessage(id: 'C10', sender: 'Dr. Amit Verma', message: 'Practice problems 15-30 from the new material for tomorrow\'s class.', time: '9:32 AM', isMe: false, isRead: false),
  ];

  // ── Achievements ──
  static const List<Achievement> achievements = [
    Achievement(id: 'ACH01', title: 'First Login', description: 'Welcome aboard! You logged in for the first time.', icon: Icons.login, date: '15 Jun 2025', isUnlocked: true, color: AppColors.primary),
    Achievement(id: 'ACH02', title: 'Perfect Week', description: '100% attendance for a full week.', icon: Icons.star, date: '22 Jun 2025', isUnlocked: true, color: AppColors.amber),
    Achievement(id: 'ACH03', title: 'Quiz Master', description: 'Scored above 90% in 3 consecutive tests.', icon: Icons.emoji_events, date: '10 Jul 2025', isUnlocked: true, color: AppColors.coral),
    Achievement(id: 'ACH04', title: 'Bookworm', description: 'Downloaded 10+ study materials.', icon: Icons.menu_book, date: '15 Aug 2025', isUnlocked: true, color: AppColors.secondary),
    Achievement(id: 'ACH05', title: 'Assignment Streak', description: 'Submit 5 assignments on time.', icon: Icons.assignment_turned_in, date: '', isUnlocked: true, color: AppColors.mint),
    Achievement(id: 'ACH06', title: 'Focus Champion', description: 'Complete 10 hours in Focus Mode.', icon: Icons.timer, date: '', isUnlocked: false, color: AppColors.skyBlue),
    Achievement(id: 'ACH07', title: 'Top Scorer', description: 'Rank #1 in any test.', icon: Icons.leaderboard, date: '', isUnlocked: false, color: AppColors.orange),
    Achievement(id: 'ACH08', title: 'All Rounder', description: 'Score above 80% in all subjects.', icon: Icons.workspace_premium, date: '', isUnlocked: false, color: AppColors.pink),
  ];

  // ── Revision Cards ──
  static const List<RevisionCard> revisionCards = [
    RevisionCard(id: 'RC01', subject: 'Physics', question: 'What is Newton\'s Second Law of Motion?', answer: 'F = ma\nThe net force acting on an object is equal to the mass of the object multiplied by its acceleration.', difficulty: 'easy'),
    RevisionCard(id: 'RC02', subject: 'Chemistry', question: 'What is Avogadro\'s Number?', answer: '6.022 × 10²³\nIt represents the number of atoms, molecules, or ions in one mole of a substance.', difficulty: 'easy'),
    RevisionCard(id: 'RC03', subject: 'Mathematics', question: 'What is the derivative of sin(x)?', answer: 'cos(x)\nThe rate of change of sine function at any point equals the cosine of that point.', difficulty: 'easy'),
    RevisionCard(id: 'RC04', subject: 'Physics', question: 'State the law of conservation of energy.', answer: 'Energy can neither be created nor destroyed, only transformed from one form to another. The total energy of an isolated system remains constant.', difficulty: 'medium'),
    RevisionCard(id: 'RC05', subject: 'Chemistry', question: 'What is the difference between ionic and covalent bonding?', answer: 'Ionic bonds: transfer of electrons between atoms (metal + non-metal).\nCovalent bonds: sharing of electrons between atoms (non-metal + non-metal).', difficulty: 'medium'),
    RevisionCard(id: 'RC06', subject: 'Mathematics', question: 'What is the integral of 1/x?', answer: 'ln|x| + C\nThe natural logarithm of the absolute value of x, plus a constant of integration.', difficulty: 'medium'),
    RevisionCard(id: 'RC07', subject: 'Physics', question: 'Explain the Doppler Effect.', answer: 'The change in frequency/wavelength of a wave in relation to an observer moving relative to the source. Frequency increases as source approaches and decreases as it recedes.', difficulty: 'hard'),
    RevisionCard(id: 'RC08', subject: 'Chemistry', question: 'What is Le Chatelier\'s Principle?', answer: 'If a dynamic equilibrium is disturbed by changing conditions, the position of equilibrium shifts to counteract the change and restore equilibrium.', difficulty: 'hard'),
    RevisionCard(id: 'RC09', subject: 'Mathematics', question: 'What is L\'Hôpital\'s Rule?', answer: 'For indeterminate forms 0/0 or ∞/∞, lim[f(x)/g(x)] = lim[f\'(x)/g\'(x)], provided the limit on the right exists.', difficulty: 'hard'),
    RevisionCard(id: 'RC10', subject: 'Physics', question: 'What is Gauss\'s Law?', answer: 'The total electric flux through any closed surface is equal to 1/ε₀ times the total charge enclosed. Φ = Q/ε₀', difficulty: 'hard'),
  ];

  // ── Motivational Quotes ──
  static const List<String> quotes = [
    '"The only way to do great work is to love what you do." — Steve Jobs',
    '"Education is the most powerful weapon you can use to change the world." — Nelson Mandela',
    '"Success is not final, failure is not fatal: it is the courage to continue that counts." — Winston Churchill',
    '"The future belongs to those who believe in the beauty of their dreams." — Eleanor Roosevelt',
    '"It does not matter how slowly you go as long as you do not stop." — Confucius',
    '"The expert in anything was once a beginner." — Helen Hayes',
    '"Believe you can and you\'re halfway there." — Theodore Roosevelt',
  ];

  static String get todayQuote {
    final index = DateTime.now().day % quotes.length;
    return quotes[index];
  }
}

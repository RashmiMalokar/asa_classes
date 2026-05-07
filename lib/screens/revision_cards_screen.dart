import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../widgets/status_badge.dart';

class RevisionCardsScreen extends StatefulWidget {
  const RevisionCardsScreen({super.key});

  @override
  State<RevisionCardsScreen> createState() => _RevisionCardsScreenState();
}

class _RevisionCardsScreenState extends State<RevisionCardsScreen> {
  String _selectedSubject = 'All';
  int _currentIndex = 0;
  bool _showAnswer = false;
  final List<String> _subjects = ['All', 'Physics', 'Chemistry', 'Mathematics'];

  List get _filteredCards {
    if (_selectedSubject == 'All') return MockData.revisionCards;
    return MockData.revisionCards
        .where((c) => c.subject == _selectedSubject)
        .toList();
  }

  Color _subjectColor(String subject) {
    switch (subject) {
      case 'Physics':
        return AppColors.primary;
      case 'Chemistry':
        return AppColors.coral;
      case 'Mathematics':
        return AppColors.secondary;
      default:
        return AppColors.skyBlue;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cards = _filteredCards;
    if (_currentIndex >= cards.length) _currentIndex = 0;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Quick Revision',
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Subject Filter
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _subjects.length,
              itemBuilder: (context, index) {
                final subject = _subjects[index];
                final isSelected = subject == _selectedSubject;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(subject),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        _selectedSubject = subject;
                        _currentIndex = 0;
                        _showAnswer = false;
                      });
                    },
                    labelStyle: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: isSelected ? Colors.white : AppColors.textSecondary,
                    ),
                    backgroundColor: Colors.white,
                    selectedColor: AppColors.primary,
                    checkmarkColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    side: BorderSide(
                      color: isSelected ? AppColors.primary : AppColors.divider,
                    ),
                  ),
                );
              },
            ),
          ),

          // Counter
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Card ${_currentIndex + 1} of ${cards.length}',
              style: GoogleFonts.inter(fontSize: 13, color: AppColors.textSecondary),
            ),
          ),

          // Flashcard
          Expanded(
            child: cards.isEmpty
                ? Center(
                    child: Text('No cards available',
                        style: GoogleFonts.poppins(
                            fontSize: 16, color: AppColors.textSecondary)),
                  )
                : GestureDetector(
                    onTap: () => setState(() => _showAnswer = !_showAnswer),
                    onHorizontalDragEnd: (details) {
                      if (details.primaryVelocity != null) {
                        if (details.primaryVelocity! < 0) {
                          // Swipe left - next
                          if (_currentIndex < cards.length - 1) {
                            setState(() {
                              _currentIndex++;
                              _showAnswer = false;
                            });
                          }
                        } else if (details.primaryVelocity! > 0) {
                          // Swipe right - previous
                          if (_currentIndex > 0) {
                            setState(() {
                              _currentIndex--;
                              _showAnswer = false;
                            });
                          }
                        }
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 400),
                        transitionBuilder: (child, animation) {
                          final rotate = Tween(begin: pi / 2, end: 0.0)
                              .animate(CurvedAnimation(
                                  parent: animation, curve: Curves.easeOut));
                          return AnimatedBuilder(
                            animation: rotate,
                            builder: (context, child) => Transform(
                              transform: Matrix4.rotationY(rotate.value),
                              alignment: Alignment.center,
                              child: child,
                            ),
                            child: child,
                          );
                        },
                        child: Container(
                          key: ValueKey('$_currentIndex-$_showAnswer'),
                          width: double.infinity,
                          padding: const EdgeInsets.all(28),
                          decoration: BoxDecoration(
                            gradient: _showAnswer
                                ? LinearGradient(
                                    colors: [
                                      _subjectColor(cards[_currentIndex].subject),
                                      _subjectColor(cards[_currentIndex].subject)
                                          .withOpacity(0.7),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  )
                                : null,
                            color: _showAnswer ? null : Colors.white,
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: _showAnswer
                                    ? _subjectColor(cards[_currentIndex].subject)
                                        .withOpacity(0.3)
                                    : Colors.black.withOpacity(0.08),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: _showAnswer
                                          ? Colors.white.withOpacity(0.2)
                                          : _subjectColor(
                                                  cards[_currentIndex].subject)
                                              .withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      cards[_currentIndex].subject,
                                      style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: _showAnswer
                                            ? Colors.white
                                            : _subjectColor(
                                                cards[_currentIndex].subject),
                                      ),
                                    ),
                                  ),
                                  StatusBadge(
                                    label: cards[_currentIndex].difficulty,
                                    color: _showAnswer ? Colors.white : null,
                                  ),
                                ],
                              ),
                              const Spacer(),
                              Icon(
                                _showAnswer ? Icons.lightbulb : Icons.help_outline,
                                size: 40,
                                color: _showAnswer
                                    ? Colors.white.withOpacity(0.5)
                                    : AppColors.textLight,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                _showAnswer
                                    ? cards[_currentIndex].answer
                                    : cards[_currentIndex].question,
                                style: GoogleFonts.poppins(
                                  fontSize: _showAnswer ? 16 : 18,
                                  fontWeight:
                                      _showAnswer ? FontWeight.w400 : FontWeight.w600,
                                  color: _showAnswer
                                      ? Colors.white
                                      : AppColors.textPrimary,
                                  height: 1.5,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const Spacer(),
                              Text(
                                _showAnswer
                                    ? 'Tap to see question'
                                    : 'Tap to reveal answer',
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: _showAnswer
                                      ? Colors.white.withOpacity(0.6)
                                      : AppColors.textLight,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
          ),

          // Navigation
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton.icon(
                  onPressed: _currentIndex > 0
                      ? () => setState(() {
                            _currentIndex--;
                            _showAnswer = false;
                          })
                      : null,
                  icon: const Icon(Icons.arrow_back, size: 18),
                  label: const Text('Previous'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.primary,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                // Dot indicators
                Row(
                  children: List.generate(
                    min(cards.length, 10),
                    (i) => Container(
                      width: 8,
                      height: 8,
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: i == _currentIndex
                            ? AppColors.primary
                            : AppColors.divider,
                      ),
                    ),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: _currentIndex < cards.length - 1
                      ? () => setState(() {
                            _currentIndex++;
                            _showAnswer = false;
                          })
                      : null,
                  icon: const Icon(Icons.arrow_forward, size: 18),
                  label: const Text('Next'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

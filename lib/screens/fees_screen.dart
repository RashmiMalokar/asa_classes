import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../widgets/animated_card.dart';
import '../widgets/status_badge.dart';

class FeesScreen extends StatelessWidget {
  const FeesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final paidFees = MockData.fees.where((f) => f.status == 'paid').toList();
    final dueFees = MockData.fees.where((f) => f.status != 'paid').toList();
    final totalPaid = paidFees.fold<double>(0, (sum, f) => sum + f.amount);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Fees & Payments',
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary Card
            AnimatedCard(
              index: 0,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: MockData.totalFeesDue > 0
                      ? AppColors.coralGradient
                      : AppColors.mintGradient,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: (MockData.totalFeesDue > 0 ? AppColors.coral : AppColors.mint)
                          .withOpacity(0.3),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text('Total Fees Due',
                        style: GoogleFonts.inter(
                            fontSize: 14, color: Colors.white.withOpacity(0.85))),
                    const SizedBox(height: 4),
                    Text(
                      '₹${MockData.totalFeesDue.toStringAsFixed(0)}',
                      style: GoogleFonts.poppins(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _SummaryPill(
                            label: 'Paid',
                            value: '₹${totalPaid.toStringAsFixed(0)}',
                            icon: Icons.check_circle),
                        const SizedBox(width: 20),
                        _SummaryPill(
                            label: 'Pending',
                            value: '${dueFees.length} items',
                            icon: Icons.pending),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Due Fees
            if (dueFees.isNotEmpty) ...[
              Text('Pending Payments',
                  style: GoogleFonts.poppins(
                      fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 10),
              ...dueFees.asMap().entries.map((e) {
                final fee = e.value;
                return AnimatedCard(
                  index: e.key + 1,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: fee.status == 'overdue'
                            ? AppColors.coral.withOpacity(0.3)
                            : AppColors.divider,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: fee.status == 'overdue'
                                ? AppColors.coral.withOpacity(0.1)
                                : AppColors.amber.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            fee.status == 'overdue'
                                ? Icons.warning_amber_rounded
                                : Icons.receipt_long,
                            color: fee.status == 'overdue'
                                ? AppColors.coral
                                : AppColors.amber,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(fee.title,
                                  style: GoogleFonts.poppins(
                                      fontSize: 14, fontWeight: FontWeight.w600)),
                              Text('Due: ${fee.dueDate}',
                                  style: GoogleFonts.inter(
                                      fontSize: 11, color: AppColors.textSecondary)),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '₹${fee.amount.toStringAsFixed(0)}',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            StatusBadge(label: fee.status),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }),
              const SizedBox(height: 20),
            ],

            // Payment History
            Text('Payment History',
                style: GoogleFonts.poppins(
                    fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            ...paidFees.asMap().entries.map((e) {
              final fee = e.value;
              return AnimatedCard(
                index: e.key + 3,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.mint.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.check_circle,
                            color: AppColors.mint, size: 22),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(fee.title,
                                style: GoogleFonts.poppins(
                                    fontSize: 14, fontWeight: FontWeight.w600)),
                            Text('Paid: ${fee.paidDate ?? ""}',
                                style: GoogleFonts.inter(
                                    fontSize: 11, color: AppColors.textSecondary)),
                            if (fee.transactionId != null)
                              Text('TXN: ${fee.transactionId}',
                                  style: GoogleFonts.inter(
                                      fontSize: 10, color: AppColors.textLight)),
                          ],
                        ),
                      ),
                      Text(
                        '₹${fee.amount.toStringAsFixed(0)}',
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppColors.mint,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _SummaryPill extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _SummaryPill({required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: Colors.white.withOpacity(0.8)),
        const SizedBox(width: 4),
        Text('$label: $value',
            style: GoogleFonts.inter(fontSize: 12, color: Colors.white.withOpacity(0.85))),
      ],
    );
  }
}

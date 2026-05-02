import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/app_theme.dart';
import '../widgets/shared_widgets.dart';

class FeatureHistoryScreen extends StatelessWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  const FeatureHistoryScreen(
      {super.key, required this.onNext, required this.onBack});

  @override
  Widget build(BuildContext context) {
    final repairs = [
      (
        Icons.opacity_rounded,
        'Dripping faucet',
        'Fixed · 3 days ago',
        AppColors.blue,
        AppColors.blueLight
      ),
      (
        Icons.electrical_services_rounded,
        'Tripped breaker',
        'Fixed · 1 week ago',
        AppColors.green,
        AppColors.greenLight
      ),
      (
        Icons.texture_rounded,
        'Wall crack',
        'Fixed · 2 weeks ago',
        AppColors.amber,
        AppColors.amberLight
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(28, 80, 28, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ChipLabel(
                text: 'Feature 3 of 3',
                bg: AppColors.blueLight,
                fg: AppColors.blue,
              ).animate().fadeIn(duration: 400.ms, delay: 100.ms),

              const SizedBox(height: 20),

              Text(
                'Track every fix.\nBuild confidence.',
                style: GoogleFonts.fraunces(
                  fontSize: 34,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                  height: 1.1,
                  letterSpacing: -0.5,
                ),
              )
                  .animate()
                  .fadeIn(duration: 500.ms, delay: 200.ms)
                  .slideY(begin: 0.2, end: 0),

              const SizedBox(height: 14),

              Text(
                'Every repair you complete is saved to your history. Over time you\'ll build a personal home maintenance log — and the confidence to handle anything.',
                style: GoogleFonts.dmSans(
                  fontSize: 15,
                  color: AppColors.inkMid,
                  height: 1.65,
                ),
              ).animate().fadeIn(duration: 500.ms, delay: 300.ms),

              const SizedBox(height: 28),

              // Stat row
              Row(
                children: [
                  _StatCard('3', 'Repairs fixed', AppColors.blueLight,
                      AppColors.blue),
                  const SizedBox(width: 10),
                  _StatCard('\$240', 'Saved vs tradesperson',
                      AppColors.greenLight, AppColors.green),
                ],
              ).animate().fadeIn(duration: 500.ms, delay: 380.ms),

              const SizedBox(height: 16),

              // History list
              ...List.generate(repairs.length, (i) {
                final (icon, title, sub, fg, bg) = repairs[i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.offWhite,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                              color: bg,
                              borderRadius: BorderRadius.circular(12)),
                          child: Icon(icon, color: fg, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(title,
                                  style: GoogleFonts.dmSans(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.ink)),
                              Text(sub,
                                  style: GoogleFonts.dmSans(
                                      fontSize: 12, color: AppColors.inkLight)),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.greenLight,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text('✓',
                              style: GoogleFonts.dmSans(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.green)),
                        ),
                      ],
                    ),
                  )
                      .animate()
                      .fadeIn(duration: 400.ms, delay: (420 + i * 70).ms)
                      .slideY(begin: 0.1, end: 0),
                );
              }),

              const Spacer(),

              PrimaryButton(
                label: 'See pricing →',
                onTap: onNext,
                isBlue: true,
              ).animate().fadeIn(duration: 400.ms, delay: 700.ms),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final Color bg;
  final Color fg;
  const _StatCard(this.value, this.label, this.bg, this.fg);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value,
                style: GoogleFonts.fraunces(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: fg,
                    letterSpacing: -0.5)),
            const SizedBox(height: 2),
            Text(label,
                style: GoogleFonts.dmSans(
                    fontSize: 12, color: fg.withOpacity(0.7))),
          ],
        ),
      ),
    );
  }
}

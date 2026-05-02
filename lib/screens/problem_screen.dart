import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/app_theme.dart';
import '../widgets/shared_widgets.dart';

class ProblemScreen extends StatelessWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  const ProblemScreen({super.key, required this.onNext, required this.onBack});

  @override
  Widget build(BuildContext context) {
    final problems = [
      (Icons.plumbing_rounded, 'Leaking tap', 'Plumber charges \$80+ just to show up'),
      (Icons.electrical_services_rounded, 'Tripped breaker', 'No idea which switch to flip'),
      (Icons.texture_rounded, 'Cracked wall', 'Looks bad, don\'t know how to patch it'),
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
                text: 'Sound familiar?',
                bg: AppColors.amberLight,
                fg: AppColors.amber,
              )
                  .animate()
                  .fadeIn(duration: 400.ms, delay: 100.ms)
                  .slideX(begin: -0.1, end: 0),

              const SizedBox(height: 20),

              Text(
                'Something broke.\nNow what?',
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
                'Most home repairs are simple — but without guidance they feel impossible. You end up Googling for 45 minutes or paying someone \$100 for a 5-minute fix.',
                style: GoogleFonts.dmSans(
                  fontSize: 15,
                  color: AppColors.inkMid,
                  height: 1.65,
                ),
              )
                  .animate()
                  .fadeIn(duration: 500.ms, delay: 300.ms),

              const SizedBox(height: 28),

              ...List.generate(problems.length, (i) {
                final (icon, title, subtitle) = problems[i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.offWhite,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Icon(icon, color: AppColors.inkMid, size: 22),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: GoogleFonts.dmSans(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.ink,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                subtitle,
                                style: GoogleFonts.dmSans(
                                  fontSize: 13,
                                  color: AppColors.inkLight,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                      .animate()
                      .fadeIn(duration: 400.ms, delay: (350 + i * 80).ms)
                      .slideX(begin: -0.08, end: 0),
                );
              }),

              const Spacer(),

              PrimaryButton(
                label: 'There\'s a better way →',
                onTap: onNext,
                isBlue: true,
              )
                  .animate()
                  .fadeIn(duration: 400.ms, delay: 650.ms)
                  .slideY(begin: 0.2, end: 0),
            ],
          ),
        ),
      ),
    );
  }
}

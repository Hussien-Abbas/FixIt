import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/app_theme.dart';
import '../widgets/shared_widgets.dart';

class FeatureGuideScreen extends StatelessWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  const FeatureGuideScreen({super.key, required this.onNext, required this.onBack});

  @override
  Widget build(BuildContext context) {
    final steps = [
      'Turn off the water supply valve under the sink',
      'Unscrew the faucet handle using a flathead screwdriver',
      'Remove the worn rubber washer at the bottom',
      'Replace with a matching washer (O-ring size 13)',
      'Reassemble and test — drip should be gone',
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
                text: 'Feature 2 of 3',
                bg: AppColors.blueLight,
                fg: AppColors.blue,
              )
                  .animate()
                  .fadeIn(duration: 400.ms, delay: 100.ms),

              const SizedBox(height: 20),

              Text(
                'Step-by-step.\nClear & simple.',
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
                'Every repair guide is broken into clear steps — no jargon, no YouTube rabbit holes. Just exactly what to do and in what order.',
                style: GoogleFonts.dmSans(
                  fontSize: 15,
                  color: AppColors.inkMid,
                  height: 1.65,
                ),
              )
                  .animate()
                  .fadeIn(duration: 500.ms, delay: 300.ms),

              const SizedBox(height: 28),

              // Steps list
              ...List.generate(steps.length, (i) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: i == 0 ? AppColors.blue : AppColors.surface,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          '${i + 1}',
                          style: GoogleFonts.dmSans(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: i == 0 ? Colors.white : AppColors.inkMid,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          steps[i],
                          style: GoogleFonts.dmSans(
                            fontSize: 14,
                            color: i == 0 ? AppColors.ink : AppColors.inkLight,
                            height: 1.4,
                            fontWeight: i == 0 ? FontWeight.w500 : FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ],
                )
                    .animate()
                    .fadeIn(duration: 350.ms, delay: (320 + i * 60).ms)
                    .slideX(begin: -0.05, end: 0),
              )),

              const Spacer(),

              PrimaryButton(
                label: 'Next',
                onTap: onNext,
                isBlue: true,
              )
                  .animate()
                  .fadeIn(duration: 400.ms, delay: 700.ms),
            ],
          ),
        ),
      ),
    );
  }
}

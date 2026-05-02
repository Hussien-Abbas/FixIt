import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/app_theme.dart';
import '../widgets/shared_widgets.dart';

class SolutionScreen extends StatelessWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  const SolutionScreen({super.key, required this.onNext, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ink,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(28, 80, 28, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ChipLabel(
                text: 'Introducing FixIt',
                bg: const Color(0x331B62F0),
                fg: const Color(0xFF7AAFF8),
              )
                  .animate()
                  .fadeIn(duration: 400.ms, delay: 100.ms),

              const SizedBox(height: 20),

              Text(
                'Point your camera.\nWe do the rest.',
                style: GoogleFonts.fraunces(
                  fontSize: 34,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  height: 1.1,
                  letterSpacing: -0.5,
                ),
              )
                  .animate()
                  .fadeIn(duration: 500.ms, delay: 200.ms)
                  .slideY(begin: 0.2, end: 0),

              const SizedBox(height: 14),

              Text(
                'FixIt uses AI to identify your home repair problem from a photo — then gives you a clear, step-by-step fix. No searching. No guessing.',
                style: GoogleFonts.dmSans(
                  fontSize: 15,
                  color: Colors.white.withOpacity(0.65),
                  height: 1.65,
                ),
              )
                  .animate()
                  .fadeIn(duration: 500.ms, delay: 300.ms),

              const SizedBox(height: 36),

              // Big visual
              _StepsVisual()
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 400.ms)
                  .slideY(begin: 0.15, end: 0),

              const Spacer(),

              PrimaryButton(
                label: 'See how it works',
                onTap: onNext,
                isBlue: true,
              )
                  .animate()
                  .fadeIn(duration: 400.ms, delay: 650.ms),
              const SizedBox(height: 12),
              GhostButton(
                label: 'Skip intro',
                onTap: () {
                  // Jump to paywall — 6 pages ahead
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepsVisual extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final steps = [
      (Icons.photo_camera_rounded, 'Snap a photo', 'of the problem'),
      (Icons.auto_fix_high_rounded, 'AI diagnoses', 'what\'s wrong'),
      (Icons.checklist_rounded, 'Follow steps', 'and fix it yourself'),
    ];

    return Row(
      children: List.generate(steps.length * 2 - 1, (i) {
        if (i.isOdd) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Icon(Icons.arrow_forward_ios_rounded,
                size: 12, color: Colors.white.withOpacity(0.3)),
          );
        }
        final (icon, title, sub) = steps[i ~/ 2];
        return Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.07),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Column(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: AppColors.blue.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, color: const Color(0xFF7AAFF8), size: 22),
                ),
                const SizedBox(height: 10),
                Text(
                  title,
                  style: GoogleFonts.dmSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 2),
                Text(
                  sub,
                  style: GoogleFonts.dmSans(
                    fontSize: 11,
                    color: Colors.white.withOpacity(0.5),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

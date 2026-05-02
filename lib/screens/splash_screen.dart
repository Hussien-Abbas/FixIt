import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/app_theme.dart';

class SplashScreen extends StatelessWidget {
  final VoidCallback onNext;
  const SplashScreen({super.key, required this.onNext});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.offWhite,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              const Spacer(flex: 2),

              // Logo
              Column(
                children: [
                  Container(
                    width: 86,
                    height: 86,
                    decoration: BoxDecoration(
                      color: AppColors.ink,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Center(
                      child: Icon(Icons.build_rounded, color: Colors.white, size: 42),
                    ),
                  )
                      .animate()
                      .fadeIn(duration: 600.ms, delay: 200.ms)
                      .scale(begin: const Offset(0.8, 0.8), duration: 600.ms, curve: Curves.easeOutBack),
                  const SizedBox(height: 18),
                  Text(
                    'FixIt',
                    style: GoogleFonts.fraunces(
                      fontSize: 44,
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink,
                      letterSpacing: -1,
                    ),
                  )
                      .animate()
                      .fadeIn(duration: 500.ms, delay: 400.ms)
                      .slideY(begin: 0.3, end: 0, duration: 500.ms, curve: Curves.easeOut),
                  const SizedBox(height: 8),
                  Text(
                    'FIX IT YOURSELF',
                    style: GoogleFonts.dmSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.inkLight,
                      letterSpacing: 2.5,
                    ),
                  )
                      .animate()
                      .fadeIn(duration: 500.ms, delay: 500.ms),
                ],
              ),

              const Spacer(flex: 1),

              // Illustration card
              _ScanIllustration()
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 600.ms)
                  .slideY(begin: 0.2, end: 0, duration: 600.ms, curve: Curves.easeOut),

              const Spacer(flex: 2),

              // CTA
              Column(
                children: [
                  _PrimaryButton(
                    label: "Get Started",
                    onTap: onNext,
                    isBlue: true,
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'No credit card required',
                    style: GoogleFonts.dmSans(
                      fontSize: 13,
                      color: AppColors.inkLight,
                    ),
                  ),
                ],
              )
                  .animate()
                  .fadeIn(duration: 500.ms, delay: 800.ms)
                  .slideY(begin: 0.2, end: 0, duration: 500.ms),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _ScanIllustration extends StatefulWidget {
  @override
  State<_ScanIllustration> createState() => _ScanIllustrationState();
}

class _ScanIllustrationState extends State<_ScanIllustration>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scanAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat(reverse: true);
    _scanAnim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 220,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Grid pattern
          CustomPaint(
            size: const Size(double.infinity, 220),
            painter: _GridPainter(),
          ),

          // Center content
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Scan ring
              SizedBox(
                width: 90,
                height: 90,
                child: AnimatedBuilder(
                  animation: _ctrl,
                  builder: (_, __) => Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 90, height: 90,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.blue.withOpacity(0.3 + _scanAnim.value * 0.4),
                            width: 2,
                          ),
                        ),
                      ),
                      Container(
                        width: 62, height: 62,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.blueLight,
                        ),
                        child: const Icon(Icons.camera_alt_rounded,
                            color: AppColors.blue, size: 28),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Point. Snap. Fix.',
                style: GoogleFonts.fraunces(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'AI identifies your problem instantly',
                style: GoogleFonts.dmSans(
                  fontSize: 13,
                  color: AppColors.inkLight,
                ),
              ),
            ],
          ),

          // Scan line
          AnimatedBuilder(
            animation: _scanAnim,
            builder: (_, __) => Positioned(
              top: 20 + _scanAnim.value * 180,
              left: 20,
              right: 20,
              child: Container(
                height: 2,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      AppColors.blue.withOpacity(0.6),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFEFEFEB)
      ..strokeWidth = 0.5;
    const step = 28.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}

class _PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool isBlue;

  const _PrimaryButton({
    required this.label,
    required this.onTap,
    this.isBlue = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 58,
        decoration: BoxDecoration(
          color: isBlue ? AppColors.blue : AppColors.ink,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Center(
          child: Text(
            label,
            style: GoogleFonts.dmSans(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.white,
              letterSpacing: 0.1,
            ),
          ),
        ),
      ),
    );
  }
}

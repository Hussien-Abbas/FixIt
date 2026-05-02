import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/app_theme.dart';
import '../widgets/shared_widgets.dart';

class FeatureCameraScreen extends StatelessWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  const FeatureCameraScreen({super.key, required this.onNext, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(28, 80, 28, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ChipLabel(
                text: 'Feature 1 of 3',
                bg: AppColors.blueLight,
                fg: AppColors.blue,
              )
                  .animate()
                  .fadeIn(duration: 400.ms, delay: 100.ms),

              const SizedBox(height: 20),

              Text(
                'Snap a photo.\nNo typing needed.',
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
                'Don\'t know what your problem is called? That\'s fine. Just take a photo — FixIt\'s AI figures it out so you don\'t have to.',
                style: GoogleFonts.dmSans(
                  fontSize: 15,
                  color: AppColors.inkMid,
                  height: 1.65,
                ),
              )
                  .animate()
                  .fadeIn(duration: 500.ms, delay: 300.ms),

              const SizedBox(height: 32),

              _CameraUI()
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 400.ms)
                  .slideY(begin: 0.15, end: 0),

              const Spacer(),

              PrimaryButton(
                label: 'Next',
                onTap: onNext,
                isBlue: true,
              )
                  .animate()
                  .fadeIn(duration: 400.ms, delay: 600.ms),
            ],
          ),
        ),
      ),
    );
  }
}

class _CameraUI extends StatefulWidget {
  @override
  State<_CameraUI> createState() => _CameraUIState();
}

class _CameraUIState extends State<_CameraUI> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  bool _scanned = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500));
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) {
        _ctrl.forward().then((_) {
          if (mounted) setState(() => _scanned = true);
        });
      }
    });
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
      height: 240,
      decoration: BoxDecoration(
        color: AppColors.offWhite,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Viewfinder corners
          ..._buildCorners(),

          // Center content
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            child: _scanned
                ? _ScannedResult()
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.photo_camera_rounded, color: AppColors.blue, size: 36),
                      const SizedBox(height: 10),
                      Text(
                        'Scanning...',
                        style: GoogleFonts.dmSans(
                          fontSize: 14,
                          color: AppColors.inkLight,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 60),
                        child: AnimatedBuilder(
                          animation: _ctrl,
                          builder: (_, __) => ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: _ctrl.value,
                              backgroundColor: AppColors.border,
                              color: AppColors.blue,
                              minHeight: 4,
                            ),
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

  List<Widget> _buildCorners() {
    return [
      Positioned(top: 20, left: 20, child: _Corner()),
      Positioned(top: 20, right: 20, child: _Corner(flipH: true)),
      Positioned(bottom: 20, left: 20, child: _Corner(flipV: true)),
      Positioned(bottom: 20, right: 20, child: _Corner(flipH: true, flipV: true)),
    ];
  }
}

class _Corner extends StatelessWidget {
  final bool flipH;
  final bool flipV;
  const _Corner({this.flipH = false, this.flipV = false});

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scaleX: flipH ? -1 : 1,
      scaleY: flipV ? -1 : 1,
      child: SizedBox(
        width: 20,
        height: 20,
        child: CustomPaint(painter: _CornerPainter()),
      ),
    );
  }
}

class _CornerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = AppColors.blue
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(0, size.height), Offset(0, 0), p);
    canvas.drawLine(Offset(0, 0), Offset(size.width, 0), p);
  }

  @override
  bool shouldRepaint(_) => false;
}

class _ScannedResult extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.greenLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.check_rounded, color: AppColors.green, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Problem identified',
                  style: GoogleFonts.dmSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  'Dripping faucet — worn washer',
                  style: GoogleFonts.dmSans(
                    fontSize: 12,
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
        .fadeIn(duration: 400.ms)
        .scale(begin: const Offset(0.9, 0.9), curve: Curves.easeOutBack);
  }
}

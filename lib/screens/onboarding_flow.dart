import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'splash_screen.dart';
import 'problem_screen.dart';
import 'solution_screen.dart';
import 'feature_camera_screen.dart';
import 'feature_guide_screen.dart';
import 'feature_history_screen.dart';
import 'paywall_screen.dart';

class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({super.key});

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  final PageController _controller = PageController();
  int _currentPage = 0;
  // Splash is index 0 — no indicator on it
  static const int _totalIndicatorPages = 5; // pages 1–5 show indicator

  void _next() {
    if (_currentPage < 6) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _back() {
    if (_currentPage > 1) {
      _controller.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          PageView(
            controller: _controller,
            physics: const NeverScrollableScrollPhysics(),
            onPageChanged: (i) => setState(() => _currentPage = i),
            children: [
              SplashScreen(onNext: _next),
              ProblemScreen(onNext: _next, onBack: _back),
              SolutionScreen(onNext: _next, onBack: _back),
              FeatureCameraScreen(onNext: _next, onBack: _back),
              FeatureGuideScreen(onNext: _next, onBack: _back),
              FeatureHistoryScreen(onNext: _next, onBack: _back),
              const PaywallScreen(),
            ],
          ),

          // Progress indicator — visible on pages 1–5
          if (_currentPage >= 1 && _currentPage <= 5)
            Positioned(
              top: 56,
              left: 0,
              right: 0,
              child: Center(
                child: AnimatedSmoothIndicator(
                  activeIndex: _currentPage - 1,
                  count: _totalIndicatorPages,
                  effect: const WormEffect(
                    dotWidth: 7,
                    dotHeight: 7,
                    activeDotColor: Color(0xFF1B62F0),
                    dotColor: Color(0xFFE2E0DA),
                    spacing: 6,
                  ),
                ),
              ),
            ),

          // Back button — visible on pages 2–5
          if (_currentPage >= 2 && _currentPage <= 5)
            Positioned(
              top: 46,
              left: 16,
              child: SafeArea(
                child: GestureDetector(
                  onTap: _back,
                  child: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7F5F2),
                      borderRadius: BorderRadius.circular(19),
                    ),
                    child: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 16,
                      color: Color(0xFF1A1A18),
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

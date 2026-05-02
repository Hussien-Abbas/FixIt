import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/app_theme.dart';

class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  // 0 = monthly, 1 = annual, 2 = lifetime
  int _selected = 1;

  final _plans = [
    _Plan(
      id: 0,
      label: 'Monthly',
      price: '\$1.99',
      period: '/ month',
      sub: 'Billed monthly',
      badge: null,
    ),
    _Plan(
      id: 1,
      label: 'Annual',
      price: '\$14.99',
      period: '/ year',
      sub: 'That\'s \$1.25/mo — save 37%',
      badge: 'BEST VALUE',
    ),
    _Plan(
      id: 2,
      label: 'Lifetime',
      price: '\$19.99',
      period: 'one-time',
      sub: 'Pay once, use forever',
      badge: null,
    ),
  ];

  void _subscribe() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'You\'re in! 🎉',
          style: GoogleFonts.fraunces(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.ink,
          ),
        ),
        content: Text(
          'This is a prototype — in the real app, payment would process here. Welcome to FixIt!',
          style: GoogleFonts.dmSans(fontSize: 14, color: AppColors.inkMid, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Got it',
                style: GoogleFonts.dmSans(
                    fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.blue)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.offWhite,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 40, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Center(
                child: Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: AppColors.ink,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.build_rounded, color: Colors.white, size: 26),
                ),
              )
                  .animate()
                  .fadeIn(duration: 400.ms, delay: 100.ms)
                  .scale(begin: const Offset(0.8, 0.8), curve: Curves.easeOutBack),

              const SizedBox(height: 18),

              Center(
                child: Text(
                  'Start fixing today',
                  style: GoogleFonts.fraunces(
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                    letterSpacing: -0.5,
                  ),
                ),
              )
                  .animate()
                  .fadeIn(duration: 400.ms, delay: 200.ms),

              const SizedBox(height: 8),

              Center(
                child: Text(
                  'One subscription. Every home repair.\nCancel anytime.',
                  style: GoogleFonts.dmSans(
                    fontSize: 14,
                    color: AppColors.inkLight,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
              )
                  .animate()
                  .fadeIn(duration: 400.ms, delay: 260.ms),

              const SizedBox(height: 28),

              // Perks
              _PerksRow()
                  .animate()
                  .fadeIn(duration: 400.ms, delay: 320.ms),

              const SizedBox(height: 24),

              // Plan cards
              ...List.generate(_plans.length, (i) {
                final plan = _plans[i];
                final isSelected = _selected == plan.id;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: GestureDetector(
                    onTap: () => setState(() => _selected = plan.id),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.ink : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected ? AppColors.ink : AppColors.border,
                          width: isSelected ? 2 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          // Radio
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isSelected ? Colors.white : AppColors.border,
                                width: 2,
                              ),
                              color: isSelected ? AppColors.blue : Colors.transparent,
                            ),
                            child: isSelected
                                ? const Icon(Icons.check, color: Colors.white, size: 13)
                                : null,
                          ),
                          const SizedBox(width: 14),

                          // Label + sub
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      plan.label,
                                      style: GoogleFonts.dmSans(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: isSelected ? Colors.white : AppColors.ink,
                                      ),
                                    ),
                                    if (plan.badge != null) ...[
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: AppColors.blue,
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: Text(
                                          plan.badge!,
                                          style: GoogleFonts.dmSans(
                                            fontSize: 9,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.white,
                                            letterSpacing: 0.5,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  plan.sub,
                                  style: GoogleFonts.dmSans(
                                    fontSize: 12,
                                    color: isSelected
                                        ? Colors.white.withOpacity(0.6)
                                        : AppColors.inkLight,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Price
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                plan.price,
                                style: GoogleFonts.fraunces(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                  color: isSelected ? Colors.white : AppColors.ink,
                                  letterSpacing: -0.3,
                                ),
                              ),
                              Text(
                                plan.period,
                                style: GoogleFonts.dmSans(
                                  fontSize: 11,
                                  color: isSelected
                                      ? Colors.white.withOpacity(0.5)
                                      : AppColors.inkLight,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  )
                      .animate()
                      .fadeIn(duration: 400.ms, delay: (380 + i * 70).ms)
                      .slideY(begin: 0.1, end: 0),
                );
              }),

              const SizedBox(height: 8),

              // CTA
              GestureDetector(
                onTap: _subscribe,
                child: Container(
                  width: double.infinity,
                  height: 58,
                  decoration: BoxDecoration(
                    color: AppColors.blue,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Center(
                    child: Text(
                      _selected == 2 ? 'Buy Lifetime Access — \$19.99' : 'Start Free Trial',
                      style: GoogleFonts.dmSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              )
                  .animate()
                  .fadeIn(duration: 400.ms, delay: 600.ms)
                  .slideY(begin: 0.15, end: 0),

              const SizedBox(height: 12),

              Center(
                child: Text(
                  '7-day free trial · Cancel anytime · No hidden fees',
                  style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.inkLight),
                  textAlign: TextAlign.center,
                ),
              )
                  .animate()
                  .fadeIn(duration: 400.ms, delay: 680.ms),

              const SizedBox(height: 20),

              // Footer links
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _FooterLink('Privacy Policy'),
                  const SizedBox(width: 4),
                  Text('·', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.inkLight)),
                  const SizedBox(width: 4),
                  _FooterLink('Terms of Use'),
                  const SizedBox(width: 4),
                  Text('·', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.inkLight)),
                  const SizedBox(width: 4),
                  _FooterLink('Restore Purchase'),
                ],
              )
                  .animate()
                  .fadeIn(duration: 400.ms, delay: 750.ms),
            ],
          ),
        ),
      ),
    );
  }
}

class _Plan {
  final int id;
  final String label;
  final String price;
  final String period;
  final String sub;
  final String? badge;
  const _Plan({required this.id, required this.label, required this.price, required this.period, required this.sub, this.badge});
}

class _PerksRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final perks = [
      (Icons.camera_alt_rounded, 'AI Photo\nDiagnosis'),
      (Icons.checklist_rounded, 'Step-by-step\nGuides'),
      (Icons.history_rounded, 'Repair\nHistory'),
    ];
    return Row(
      children: perks.map((p) {
        final (icon, label) = p;
        return Expanded(
          child: Column(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.blueLight,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: AppColors.blue, size: 22),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: GoogleFonts.dmSans(
                    fontSize: 11, color: AppColors.inkMid, height: 1.3),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String text;
  const _FooterLink(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.dmSans(
        fontSize: 11,
        color: AppColors.inkLight,
        decoration: TextDecoration.underline,
      ),
    );
  }
}

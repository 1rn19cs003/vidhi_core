import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../i18n/vidhi_text.dart';
import '../theme/vidhi_theme.dart';

class VidhiSplashScreen extends StatefulWidget {
  final String title;
  final String subtitle;
  final String? logoAsset;

  const VidhiSplashScreen({
    super.key,
    this.title = 'Vidhi',
    this.subtitle = 'Sacred Rituals · ID-checked Panditjis',
    this.logoAsset,
  });

  @override
  State<VidhiSplashScreen> createState() => _VidhiSplashScreenState();
}

class _VidhiSplashScreenState extends State<VidhiSplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF8F3), Color(0xFFFFE7D6), Color(0xFFFFF8F3)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _ctrl,
              builder: (_, child) {
                final pulse = 1.0 + 0.06 * math.sin(_ctrl.value * 2 * math.pi);
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    Transform.rotate(
                      angle: _ctrl.value * 2 * math.pi,
                      child: Container(
                        width: 156,
                        height: 156,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: VidhiColors.primary.withValues(alpha: 0.25),
                            width: 2,
                          ),
                          gradient: SweepGradient(
                            colors: [
                              VidhiColors.primary.withValues(alpha: 0.0),
                              VidhiColors.primary.withValues(alpha: 0.35),
                              VidhiColors.primary.withValues(alpha: 0.0),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Transform.scale(
                      scale: pulse,
                      child: Container(
                        width: 122,
                        height: 122,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: VidhiColors.primary.withValues(
                                alpha: 0.28,
                              ),
                              blurRadius: 24,
                              spreadRadius: 4,
                            ),
                          ],
                        ),
                        child: child,
                      ),
                    ),
                  ],
                );
              },
              child: ClipOval(
                child: widget.logoAsset != null
                    ? Image.asset(widget.logoAsset!, fit: BoxFit.cover)
                    : const Icon(
                        Icons.temple_hindu_rounded,
                        size: 56,
                        color: VidhiColors.primary,
                      ),
              ),
            ),
            const SizedBox(height: 26),
            Text(
              tr(widget.title),
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.5,
                color: VidhiColors.primaryDark,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              tr(widget.subtitle),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: VidhiColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

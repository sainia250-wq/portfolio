import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:portfolio/core/constants/constants.dart';
import 'package:portfolio/core/theme/theme.dart';
import 'package:portfolio/core/responsive/responsive.dart';
import 'package:portfolio/widgets/glass_container.dart';
import 'package:portfolio/widgets/scroll_reveal.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final double contentPadding = isMobile ? 24.0 : 60.0;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: contentPadding, vertical: 80),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section Title
              ScrollReveal(
                child: Row(
                  children: [
                    Text(
                      "01. ",
                      style: GoogleFonts.outfit(
                        fontSize: isMobile ? 20 : 24,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.accent,
                      ),
                    ),
                    Text(
                      "About Me",
                      style: GoogleFonts.outfit(
                        fontSize: isMobile ? 28 : 36,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Container(
                        height: 1,
                        color: isDark ? Colors.white10 : Colors.black12,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 50),

              // Responsive Content
              ResponsiveLayout(
                mobile: Column(
                  children: [
                    ScrollReveal(
                      child: _buildSummaryCard(context),
                    ),
                    const SizedBox(height: 30),
                    ScrollReveal(
                      delay: const Duration(milliseconds: 150),
                      child: _buildStatsGrid(context),
                    ),
                  ],
                ),
                desktop: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 6,
                      child: ScrollReveal(
                        direction: Axis.horizontal,
                        offset: -45.0,
                        child: _buildSummaryCard(context),
                      ),
                    ),
                    const SizedBox(width: 40),
                    Expanded(
                      flex: 5,
                      child: ScrollReveal(
                        direction: Axis.horizontal,
                        offset: 45.0,
                        delay: const Duration(milliseconds: 150),
                        child: _buildStatsGrid(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryCard(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return GlassContainer(
      opacity: 0.04,
      borderRadius: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Who am I?",
            style: GoogleFonts.outfit(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppTheme.primary,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            "I am a passionate Flutter Developer and Mobile Application Engineer based in Jaipur, India. Over the past 3+ years, I've dedicated my professional career to building production-ready, highly intuitive, and high-performance apps for both iOS and Android platforms.",
            style: theme.textTheme.bodyLarge?.copyWith(
              color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
              fontSize: 16,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            "My focus lies at the intersection of robust backend integration (Firebase, Firestore, REST APIs) and sleek, user-centric interface design. I thrive on translating intricate design mockups into smooth, interactive, and optimized application lifecycles.",
            style: theme.textTheme.bodyLarge?.copyWith(
              color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
              fontSize: 16,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 30),
          Text(
            "Education",
            style: GoogleFonts.outfit(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.secondary,
            ),
          ),
          const SizedBox(height: 12),
          ...AppConstants.education.asMap().entries.map((entry) {
            final index = entry.key;
            final edu = entry.value;
            return ScrollReveal(
              delay: Duration(milliseconds: 150 + index * 100),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.school_outlined,
                      color: AppTheme.accent,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            edu["degree"]!,
                            style: GoogleFonts.outfit(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            edu["institution"]!,
                            style: theme.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildStatsGrid(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: ScrollReveal(
                delay: const Duration(milliseconds: 50),
                child: _buildStatCard(
                  context,
                  targetValue: 3,
                  suffix: "+",
                  title: "Years of Experience",
                  icon: Icons.work_history_outlined,
                  color: AppTheme.primary,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ScrollReveal(
                delay: const Duration(milliseconds: 150),
                child: _buildStatCard(
                  context,
                  targetValue: 6,
                  suffix: "+",
                  title: "Production Projects",
                  icon: Icons.code_rounded,
                  color: AppTheme.secondary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: ScrollReveal(
                delay: const Duration(milliseconds: 250),
                child: _buildStatCard(
                  context,
                  targetValue: 100,
                  suffix: "%",
                  title: "Client Satisfaction",
                  icon: Icons.sentiment_satisfied_alt_outlined,
                  color: AppTheme.accent,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ScrollReveal(
                delay: const Duration(milliseconds: 350),
                child: _buildStatCard(
                  context,
                  targetValue: 10,
                  suffix: "+",
                  title: "Tech Stack Tools",
                  icon: Icons.integration_instructions_outlined,
                  color: Colors.pinkAccent,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required int targetValue,
    required String suffix,
    required String title,
    required IconData icon,
    required Color color,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return GlassContainer(
      opacity: 0.03,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      borderRadius: 16,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: color,
              size: 28,
            ),
          ),
          const SizedBox(height: 16),
          AnimatedCounter(
            targetValue: targetValue,
            suffix: suffix,
            style: GoogleFonts.outfit(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

class AnimatedCounter extends StatefulWidget {
  final int targetValue;
  final String suffix;
  final TextStyle style;

  const AnimatedCounter({
    super.key,
    required this.targetValue,
    required this.suffix,
    required this.style,
  });

  @override
  State<AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _hasAnimated = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutExpo,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key('counter_${widget.targetValue}'),
      onVisibilityChanged: (visibilityInfo) {
        if (visibilityInfo.visibleFraction > 0.3 && !_hasAnimated) {
          _controller.forward();
          _hasAnimated = true;
        }
      },
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          final currentValue = (_animation.value * widget.targetValue).toInt();
          return Text(
            '$currentValue${widget.suffix}',
            style: widget.style,
          );
        },
      ),
    );
  }
}

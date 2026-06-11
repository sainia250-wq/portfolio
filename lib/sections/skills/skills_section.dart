import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:portfolio/core/constants/constants.dart';
import 'package:portfolio/core/theme/theme.dart';
import 'package:portfolio/core/responsive/responsive.dart';
import 'package:portfolio/widgets/glass_container.dart';
import 'package:portfolio/widgets/scroll_reveal.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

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
                      "02. ",
                      style: GoogleFonts.outfit(
                        fontSize: isMobile ? 20 : 24,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.accent,
                      ),
                    ),
                    Text(
                      "Skills & Expertise",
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

              // Sub-title
              ScrollReveal(
                delay: const Duration(milliseconds: 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "My Superpowers",
                      style: GoogleFonts.outfit(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "Here is an overview of the core technologies, tools, and practices I specialize in to build premium apps.",
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              // Responsive Layout
              ResponsiveLayout(
                mobile: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildExpertiseGrid(context, crossAxisCount: 1),
                    const SizedBox(height: 50),
                    _buildSkillBars(context),
                  ],
                ),
                tablet: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildExpertiseGrid(context, crossAxisCount: 2),
                    const SizedBox(height: 50),
                    _buildSkillBars(context),
                  ],
                ),
                desktop: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 6,
                      child: _buildExpertiseGrid(context, crossAxisCount: 2),
                    ),
                    const SizedBox(width: 50),
                    Expanded(
                      flex: 5,
                      child: _buildSkillBars(context),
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

  Widget _buildExpertiseGrid(BuildContext context, {required int crossAxisCount}) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: AppConstants.expertise.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: crossAxisCount == 1 ? 2.0 : 1.3,
      ),
      itemBuilder: (context, index) {
        final item = AppConstants.expertise[index];
        IconData itemIcon;
        Color itemColor;

        switch (item["icon"]) {
          case "mobile":
            itemIcon = Icons.phone_android;
            itemColor = AppTheme.primary;
            break;
          case "database":
            itemIcon = Icons.storage;
            itemColor = AppTheme.secondary;
            break;
          case "sync":
            itemIcon = Icons.sync_alt;
            itemColor = AppTheme.accent;
            break;
          default:
            itemIcon = Icons.speed;
            itemColor = Colors.orangeAccent;
        }

        return ScrollReveal(
          delay: Duration(milliseconds: index * 75),
          child: HoverCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: itemColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    itemIcon,
                    color: itemColor,
                    size: 24,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  item["title"]!,
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: Text(
                    item["description"]!,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSkillBars(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Technical Proficiency",
          style: GoogleFonts.outfit(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 24),
        ...AppConstants.skills.asMap().entries.map((entry) {
          final index = entry.key;
          final skill = entry.value;
          return Padding(
            padding: const EdgeInsets.only(bottom: 20.0),
            child: ScrollReveal(
              delay: Duration(milliseconds: index * 100),
              child: SkillProgressBar(
                name: skill["name"],
                percentage: skill["level"],
              ),
            ),
          );
        }),
      ],
    );
  }
}

class SkillProgressBar extends StatefulWidget {
  final String name;
  final double percentage;

  const SkillProgressBar({
    super.key,
    required this.name,
    required this.percentage,
  });

  @override
  State<SkillProgressBar> createState() => _SkillProgressBarState();
}

class _SkillProgressBarState extends State<SkillProgressBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _hasAnimated = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return VisibilityDetector(
      key: Key('skill_progress_${widget.name}'),
      onVisibilityChanged: (visibilityInfo) {
        if (visibilityInfo.visibleFraction > 0.3 && !_hasAnimated) {
          _controller.forward();
          _hasAnimated = true;
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.name,
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              AnimatedBuilder(
                animation: _animation,
                builder: (context, child) {
                  final percentText = (_animation.value * widget.percentage * 100).toInt();
                  return Text(
                    "$percentText%",
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: AppTheme.accent,
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 8),
          AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return Stack(
                children: [
                  // Track
                  Container(
                    height: 8,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  // Progress Fill
                  FractionallySizedBox(
                    widthFactor: _animation.value * widget.percentage,
                    child: Container(
                      height: 8,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppTheme.primary, AppTheme.accent],
                        ),
                        borderRadius: BorderRadius.circular(4),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.primary.withValues(alpha: 0.3),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class HoverCard extends StatefulWidget {
  final Widget child;
  final double scale;

  const HoverCard({
    super.key,
    required this.child,
    this.scale = 1.03,
  });

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? widget.scale : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: _isHovered
                ? [
                    BoxShadow(
                      color: AppTheme.primary.withValues(alpha: isDark ? 0.15 : 0.08),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    )
                  ]
                : [],
          ),
          child: GlassContainer(
            opacity: _isHovered ? 0.08 : 0.03,
            borderColor: _isHovered 
                ? AppTheme.primary.withValues(alpha: 0.4) 
                : null,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

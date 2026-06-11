import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:portfolio/core/theme/theme.dart';
import 'package:portfolio/core/responsive/responsive.dart';
import 'package:portfolio/widgets/glass_container.dart';
import 'package:portfolio/widgets/particle_background.dart';

// Import all sections
import 'package:portfolio/sections/hero/hero_section.dart';
import 'package:portfolio/sections/about/about_section.dart';
import 'package:portfolio/sections/skills/skills_section.dart';
import 'package:portfolio/sections/experience/experience_section.dart';
import 'package:portfolio/sections/projects/projects_section.dart';
import 'package:portfolio/sections/contact/contact_section.dart';
import 'package:portfolio/sections/footer/footer.dart';

class HomePage extends StatefulWidget {
  final ThemeMode currentThemeMode;
  final ValueChanged<ThemeMode> onThemeChanged;

  const HomePage({
    super.key,
    required this.currentThemeMode,
    required this.onThemeChanged,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  
  // Section Global Keys for scrolling
  final GlobalKey _heroKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _experienceKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  final List<String> _navItems = [
    "Home",
    "About",
    "Skills",
    "Experience",
    "Projects",
    "Contact"
  ];

  int _activeSectionIndex = 0;
  bool _isNavbarSticky = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    // Determine sticky navbar activation
    if (_scrollController.offset > 50 && !_isNavbarSticky) {
      setState(() => _isNavbarSticky = true);
    } else if (_scrollController.offset <= 50 && _isNavbarSticky) {
      setState(() => _isNavbarSticky = false);
    }

    // Determine active section based on scroll offset
    _updateActiveSection();
  }

  void _updateActiveSection() {
    final sections = [
      _heroKey,
      _aboutKey,
      _skillsKey,
      _experienceKey,
      _projectsKey,
      _contactKey,
    ];

    double minDistance = double.infinity;
    int closestIndex = 0;

    for (int i = 0; i < sections.length; i++) {
      final key = sections[i];
      if (key.currentContext != null) {
        final renderBox = key.currentContext!.findRenderObject() as RenderBox?;
        if (renderBox != null) {
          final position = renderBox.localToGlobal(Offset.zero);
          // Distance from top of the screen (y = 0)
          final distance = position.dy.abs();
          if (distance < minDistance) {
            minDistance = distance;
            closestIndex = i;
          }
        }
      }
    }

    if (closestIndex != _activeSectionIndex) {
      setState(() {
        _activeSectionIndex = closestIndex;
      });
    }
  }

  void _scrollToSection(int index) {
    final keys = [
      _heroKey,
      _aboutKey,
      _skillsKey,
      _experienceKey,
      _projectsKey,
      _contactKey,
    ];

    final targetKey = keys[index];
    if (targetKey.currentContext != null) {
      Scrollable.ensureVisible(
        targetKey.currentContext!,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOutCubic,
      );
    }
    
    // Set active index directly on click for fast feedback
    setState(() {
      _activeSectionIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      drawer: ResponsiveLayout.isMobile(context) ? _buildDrawer() : null,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(90),
        child: _buildNavbar(),
      ),
      body: ParticleBackground(
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
              // Sections
              Container(key: _heroKey, child: HeroSection(
                onContactTap: () => _scrollToSection(5),
                onProjectsTap: () => _scrollToSection(4),
              )),
              Container(key: _aboutKey, child: const AboutSection()),
              Container(key: _skillsKey, child: const SkillsSection()),
              Container(key: _experienceKey, child: const ExperienceSection()),
              Container(key: _projectsKey, child: const ProjectsSection()),
              Container(key: _contactKey, child: const ContactSection()),
              const Footer(),
            ],
          ),
        ),
      ),
    );
  }

  // Navbar builder
  Widget _buildNavbar() {
    final isMobile = ResponsiveLayout.isMobile(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      child: GlassContainer(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        borderRadius: 20,
        blur: 15.0,
        opacity: _isNavbarSticky ? 0.12 : 0.03,
        borderColor: _isNavbarSticky 
            ? (isDark ? Colors.white.withValues(alpha: 0.12) : Colors.black.withValues(alpha: 0.08))
            : Colors.transparent,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Logo
            Animate(
              effects: const [
                FadeEffect(duration: Duration(milliseconds: 500)),
                SlideEffect(begin: Offset(-0.2, 0), curve: Curves.easeOutCubic, duration: Duration(milliseconds: 500)),
              ],
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () => _scrollToSection(0),
                  child: Text(
                    "AS.",
                    style: GoogleFonts.outfit(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.primary,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
              ),
            ),

            // Navigation Items & theme toggle
            if (!isMobile)
              Row(
                children: [
                  ...List.generate(_navItems.length, (index) {
                    final isActive = _activeSectionIndex == index;
                    return Animate(
                      effects: [
                        FadeEffect(delay: Duration(milliseconds: 100 + index * 50), duration: const Duration(milliseconds: 400)),
                        SlideEffect(delay: Duration(milliseconds: 100 + index * 50), duration: const Duration(milliseconds: 400), begin: const Offset(0, -0.3), curve: Curves.easeOutCubic),
                      ],
                      child: Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: NavigationButton(
                          text: _navItems[index],
                          isActive: isActive,
                          onTap: () => _scrollToSection(index),
                        ),
                      ),
                    );
                  }),
                  const SizedBox(width: 12),
                  // Vertical Divider
                  Animate(
                    effects: const [
                      FadeEffect(delay: Duration(milliseconds: 400), duration: Duration(milliseconds: 300)),
                    ],
                    child: Container(
                      height: 20,
                      width: 1,
                      color: isDark ? Colors.white24 : Colors.black26,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Animate(
                    effects: const [
                      FadeEffect(delay: Duration(milliseconds: 450), duration: Duration(milliseconds: 400)),
                      SlideEffect(begin: Offset(0, -0.3), curve: Curves.easeOutCubic, duration: Duration(milliseconds: 400), delay: Duration(milliseconds: 450)),
                    ],
                    child: _buildThemeToggle(),
                  ),
                ],
              )
            else
              Animate(
                effects: const [
                  FadeEffect(delay: Duration(milliseconds: 200), duration: Duration(milliseconds: 500)),
                  SlideEffect(begin: Offset(0.2, 0), curve: Curves.easeOutCubic, duration: Duration(milliseconds: 500), delay: Duration(milliseconds: 200)),
                ],
                child: Row(
                  children: [
                    _buildThemeToggle(),
                    const SizedBox(width: 8),
                    Builder(
                      builder: (context) => IconButton(
                        icon: const Icon(Icons.menu),
                        onPressed: () => Scaffold.of(context).openDrawer(),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeToggle() {
    final isDark = widget.currentThemeMode == ThemeMode.dark;
    return IconButton(
      icon: Icon(
        isDark ? Icons.light_mode : Icons.dark_mode,
        color: isDark ? Colors.orangeAccent : AppTheme.primary,
      ),
      tooltip: isDark ? "Switch to Light Mode" : "Switch to Dark Mode",
      onPressed: () {
        widget.onThemeChanged(
          isDark ? ThemeMode.light : ThemeMode.dark,
        );
      },
    );
  }

  // Drawer for Mobile
  Widget _buildDrawer() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Drawer(
      backgroundColor: isDark ? AppTheme.darkBg : AppTheme.lightBg,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "AS.",
                    style: GoogleFonts.outfit(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.primary,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            const Divider(),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _navItems.length,
                itemBuilder: (context, index) {
                  final isActive = _activeSectionIndex == index;
                  return ListTile(
                    title: Text(
                      _navItems[index],
                      style: GoogleFonts.outfit(
                        fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                        color: isActive ? AppTheme.primary : null,
                      ),
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollToSection(index);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NavigationButton extends StatefulWidget {
  final String text;
  final bool isActive;
  final VoidCallback onTap;

  const NavigationButton({
    super.key,
    required this.text,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<NavigationButton> createState() => _NavigationButtonState();
}

class _NavigationButtonState extends State<NavigationButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    Color getTextColor() {
      if (widget.isActive) return AppTheme.primary;
      if (_isHovered) return isDark ? Colors.white : Colors.black;
      return isDark ? Colors.white60 : Colors.black54;
    }

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: TextButton(
        onPressed: widget.onTap,
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.text,
              style: GoogleFonts.outfit(
                color: getTextColor(),
                fontWeight: widget.isActive ? FontWeight.bold : FontWeight.w500,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 4),
            // Custom active underline dot indicator
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: 4,
              width: widget.isActive ? 16 : (_isHovered ? 8 : 0),
              decoration: BoxDecoration(
                color: AppTheme.primary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

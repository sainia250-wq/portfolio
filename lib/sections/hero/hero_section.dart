import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:portfolio/core/constants/constants.dart';
import 'package:portfolio/core/theme/theme.dart';
import 'package:portfolio/core/responsive/responsive.dart';
import 'package:portfolio/widgets/glass_container.dart';

class HeroSection extends StatefulWidget {
  final VoidCallback onContactTap;
  final VoidCallback onProjectsTap;

  const HeroSection({
    super.key,
    required this.onContactTap,
    required this.onProjectsTap,
  });

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> {
  bool _isHoveredResume = false;
  bool _isHoveredProjects = false;
  bool _isHoveredContact = false;

  Future<void> _launchUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint("Could not launch $urlString");
    }
  }

  Future<void> _makeCall(String phoneNumber) async {
    final Uri url = Uri(scheme: 'tel', path: phoneNumber);
    if (!await launchUrl(url)) {
      debugPrint("Could not place call to $phoneNumber");
    }
  }

  Future<void> _sendEmail(String emailAddress) async {
    final Uri url = Uri(scheme: 'mailto', path: emailAddress);
    if (!await launchUrl(url)) {
      debugPrint("Could not send email to $emailAddress");
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = ResponsiveLayout.isMobile(context);

    final double contentPadding = isMobile ? 24.0 : 60.0;
    
    // Grid or Row/Column layout based on screen width
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: size.height - 80, // Navbar offset
      ),
      padding: EdgeInsets.symmetric(horizontal: contentPadding, vertical: 40),
      child: Center(
        child: ResponsiveLayout(
          mobile: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildAvatar(),
              const SizedBox(height: 32),
              _buildIntroText(isCenter: true),
              const SizedBox(height: 32),
              Animate(
                effects: const [
                  FadeEffect(delay: Duration(milliseconds: 600), duration: Duration(milliseconds: 500)),
                  SlideEffect(begin: Offset(0, 0.2), curve: Curves.easeOutCubic, duration: Duration(milliseconds: 500), delay: Duration(milliseconds: 600)),
                ],
                child: _buildCTAs(isCenter: true),
              ),
              const SizedBox(height: 40),
              Animate(
                effects: const [
                  FadeEffect(delay: Duration(milliseconds: 700), duration: Duration(milliseconds: 500)),
                  SlideEffect(begin: Offset(0, 0.2), curve: Curves.easeOutCubic, duration: Duration(milliseconds: 500), delay: Duration(milliseconds: 700)),
                ],
                child: _buildSocials(isCenter: true),
              ),
            ],
          ),
          desktop: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 5,
                child: _buildIntroText(isCenter: false),
              ),
              const SizedBox(width: 40),
              Expanded(
                flex: 4,
                child: Center(child: _buildAvatar()),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Animate(
      effects: const [
        FadeEffect(duration: Duration(milliseconds: 800)),
        ScaleEffect(duration: Duration(milliseconds: 800), begin: Offset(0.8, 0.8)),
      ],
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Ambient blurred image glow/shadow (Cutout projection shadow)
          Positioned(
            bottom: -12, // Offset downwards for drop-shadow feel
            child: Opacity(
              opacity: isDark ? 0.45 : 0.3,
              child: Container(
                width: 250,
                height: 250,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                ),
                clipBehavior: Clip.antiAlias,
                child: ImageFiltered(
                  imageFilter: ImageFilter.blur(sigmaX: 28, sigmaY: 28),
                  child: Image.asset(
                    AppConstants.profileImage,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),

          // Outer Glow
          Container(
            width: 280,
            height: 280,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primary.withValues(alpha: isDark ? 0.25 : 0.1),
                  blurRadius: 45,
                  spreadRadius: 6,
                ),
                BoxShadow(
                  color: AppTheme.secondary.withValues(alpha: isDark ? 0.20 : 0.08),
                  blurRadius: 45,
                  spreadRadius: -6,
                ),
              ],
            ),
          ),
          // Ring Border
          Container(
            width: 270,
            height: 270,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [AppTheme.primary, AppTheme.secondary, AppTheme.accent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).scaffoldBackgroundColor,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: ClipOval(
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: isDark
                              ? [Colors.white.withValues(alpha: 0.12), Colors.transparent]
                              : [Colors.black.withValues(alpha: 0.08), Colors.transparent],
                          radius: 0.85,
                        ),
                      ),
                      child: Image.asset(
                        AppConstants.profileImage,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: AppTheme.primary.withValues(alpha: 0.2),
                          child: const Icon(
                            Icons.person,
                            size: 100,
                            color: AppTheme.primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIntroText({required bool isCenter}) {
    final theme = Theme.of(context);
    final isMobile = ResponsiveLayout.isMobile(context);
    final isDark = theme.brightness == Brightness.dark;

    final crossAxisAlignment =
        isCenter ? CrossAxisAlignment.center : CrossAxisAlignment.start;

    return Column(
      crossAxisAlignment: crossAxisAlignment,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Location Tag
        Animate(
          effects: const [
            FadeEffect(delay: Duration(milliseconds: 100), duration: Duration(milliseconds: 500)),
            SlideEffect(begin: Offset(0, 0.2), curve: Curves.easeOutCubic, duration: Duration(milliseconds: 500), delay: Duration(milliseconds: 100)),
          ],
          child: GlassContainer(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            borderRadius: 30,
            opacity: 0.05,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.location_on,
                  color: AppTheme.accent,
                  size: 16,
                ),
                const SizedBox(width: 8),
                Text(
                  AppConstants.location,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: isDark ? Colors.white70 : Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        
        // Greeting
        Animate(
          effects: const [
            FadeEffect(delay: Duration(milliseconds: 200), duration: Duration(milliseconds: 500)),
            SlideEffect(begin: Offset(0, 0.2), curve: Curves.easeOutCubic, duration: Duration(milliseconds: 500), delay: Duration(milliseconds: 200)),
          ],
          child: Text(
            "Hello, I'm",
            style: GoogleFonts.outfit(
              fontSize: isMobile ? 20 : 26,
              fontWeight: FontWeight.w500,
              color: isDark ? Colors.white70 : Colors.black87,
            ),
          ),
        ),
        const SizedBox(height: 8),

        // Name
        Animate(
          effects: const [
            FadeEffect(delay: Duration(milliseconds: 300), duration: Duration(milliseconds: 500)),
            SlideEffect(begin: Offset(0, 0.2), curve: Curves.easeOutCubic, duration: Duration(milliseconds: 500), delay: Duration(milliseconds: 300)),
          ],
          child: Text(
            AppConstants.name,
            style: GoogleFonts.outfit(
              fontSize: isMobile ? 42 : 68,
              fontWeight: FontWeight.w800,
              height: 1.1,
              shadows: [
                Shadow(
                  color: AppTheme.primary.withValues(alpha: 0.3),
                  offset: const Offset(0, 4),
                  blurRadius: 12,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Animated Typing Roles
        Animate(
          effects: const [
            FadeEffect(delay: Duration(milliseconds: 400), duration: Duration(milliseconds: 500)),
            SlideEffect(begin: Offset(0, 0.2), curve: Curves.easeOutCubic, duration: Duration(milliseconds: 500), delay: Duration(milliseconds: 400)),
          ],
          child: SizedBox(
            height: isMobile ? 36 : 48,
            child: Row(
              mainAxisAlignment: isCenter ? MainAxisAlignment.center : MainAxisAlignment.start,
              children: [
                Text(
                  "I am a ",
                  style: GoogleFonts.outfit(
                    fontSize: isMobile ? 22 : 30,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
                DefaultTextStyle(
                  style: GoogleFonts.outfit(
                    fontSize: isMobile ? 22 : 30,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primary,
                  ),
                  child: AnimatedTextKit(
                    repeatForever: true,
                    animatedTexts: AppConstants.roles.map((role) {
                      return TypewriterAnimatedText(
                        role,
                        speed: const Duration(milliseconds: 100),
                        cursor: '|',
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Bio
        Animate(
          effects: const [
            FadeEffect(delay: Duration(milliseconds: 500), duration: Duration(milliseconds: 500)),
            SlideEffect(begin: Offset(0, 0.2), curve: Curves.easeOutCubic, duration: Duration(milliseconds: 500), delay: Duration(milliseconds: 500)),
          ],
          child: SizedBox(
            width: 540,
            child: Text(
              AppConstants.bio,
              textAlign: isCenter ? TextAlign.center : TextAlign.start,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
                height: 1.6,
                fontSize: isMobile ? 15 : 18,
              ),
            ),
          ),
        ),
        if (!isCenter) ...[
          const SizedBox(height: 40),
          Animate(
            effects: const [
              FadeEffect(delay: Duration(milliseconds: 600), duration: Duration(milliseconds: 500)),
              SlideEffect(begin: Offset(0, 0.2), curve: Curves.easeOutCubic, duration: Duration(milliseconds: 500), delay: Duration(milliseconds: 600)),
            ],
            child: _buildCTAs(isCenter: false),
          ),
          const SizedBox(height: 40),
          Animate(
            effects: const [
              FadeEffect(delay: Duration(milliseconds: 700), duration: Duration(milliseconds: 500)),
              SlideEffect(begin: Offset(0, 0.2), curve: Curves.easeOutCubic, duration: Duration(milliseconds: 500), delay: Duration(milliseconds: 700)),
            ],
            child: _buildSocials(isCenter: false),
          ),
        ]
      ],
    );
  }

  Widget _buildCTAs({required bool isCenter}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Wrap(
      alignment: isCenter ? WrapAlignment.center : WrapAlignment.start,
      spacing: 16,
      runSpacing: 16,
      children: [
        // CTA: Connect
        MouseRegion(
          onEnter: (_) => setState(() => _isHoveredContact = true),
          onExit: (_) => setState(() => _isHoveredContact = false),
          child: AnimatedScale(
            scale: _isHoveredContact ? 1.05 : 1.0,
            duration: const Duration(milliseconds: 150),
            child: ElevatedButton(
              onPressed: widget.onContactTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: _isHoveredContact ? 12 : 2,
                shadowColor: AppTheme.primary.withValues(alpha: 0.5),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text(
                    "Let's Connect",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward, size: 18),
                ],
              ),
            ),
          ),
        ),

        // CTA: Projects
        MouseRegion(
          onEnter: (_) => setState(() => _isHoveredProjects = true),
          onExit: (_) => setState(() => _isHoveredProjects = false),
          child: AnimatedScale(
            scale: _isHoveredProjects ? 1.05 : 1.0,
            duration: const Duration(milliseconds: 150),
            child: OutlinedButton(
              onPressed: widget.onProjectsTap,
              style: OutlinedButton.styleFrom(
                foregroundColor: isDark ? Colors.white : Colors.black87,
                side: BorderSide(
                  color: isDark ? Colors.white24 : Colors.black26,
                  width: 1.5,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "View My Work",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ),
        ),

        // CTA: Resume
        MouseRegion(
          onEnter: (_) => setState(() => _isHoveredResume = true),
          onExit: (_) => setState(() => _isHoveredResume = false),
          child: AnimatedScale(
            scale: _isHoveredResume ? 1.05 : 1.0,
            duration: const Duration(milliseconds: 150),
            child: ElevatedButton.icon(
              onPressed: () => _launchUrl(AppConstants.resumeUrl),
              icon: const Icon(Icons.download_rounded, size: 18),
              label: const Text(
                "Resume",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.secondary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: _isHoveredResume ? 12 : 2,
                shadowColor: AppTheme.secondary.withValues(alpha: 0.5),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSocials({required bool isCenter}) {
    return Row(
      mainAxisAlignment: isCenter ? MainAxisAlignment.center : MainAxisAlignment.start,
      children: [
        _buildSocialIcon(
          icon: FontAwesomeIcons.linkedinIn,
          url: AppConstants.linkedin,
          tooltip: "LinkedIn",
        ),
        const SizedBox(width: 12),
        _buildSocialIcon(
          icon: FontAwesomeIcons.github,
          url: AppConstants.github,
          tooltip: "GitHub",
        ),
        const SizedBox(width: 12),
        _buildSocialIcon(
          icon: Icons.email_outlined,
          onTap: () => _sendEmail(AppConstants.email),
          tooltip: "Email Me",
        ),
        const SizedBox(width: 12),
        _buildSocialIcon(
          icon: Icons.phone_android,
          onTap: () => _makeCall(AppConstants.phone),
          tooltip: "Call Me",
        ),
      ],
    );
  }

  Widget _buildSocialIcon({
    required IconData icon,
    String? url,
    VoidCallback? onTap,
    required String tooltip,
  }) {
    return Tooltip(
      message: tooltip,
      child: HoverIconButton(
        icon: icon,
        onTap: () {
          if (url != null) {
            _launchUrl(url);
          } else if (onTap != null) {
            onTap();
          }
        },
      ),
    );
  }
}

class HoverIconButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;

  const HoverIconButton({
    super.key,
    required this.icon,
    required this.onTap,
  });

  @override
  State<HoverIconButton> createState() => _HoverIconButtonState();
}

class _HoverIconButtonState extends State<HoverIconButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _isHovered 
                ? AppTheme.primary 
                : (isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.04)),
            border: Border.all(
              color: _isHovered 
                  ? AppTheme.primary 
                  : (isDark ? Colors.white.withValues(alpha: 0.1) : Colors.black.withValues(alpha: 0.1)),
            ),
          ),
          child: Center(
            child: FaIcon(
              widget.icon,
              size: 20,
              color: _isHovered 
                  ? Colors.white 
                  : (isDark ? Colors.white70 : Colors.black54),
            ),
          ),
        ),
      ),
    );
  }
}

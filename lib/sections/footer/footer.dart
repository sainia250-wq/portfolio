import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:portfolio/core/constants/constants.dart';
import 'package:portfolio/core/theme/theme.dart';
import 'package:portfolio/core/responsive/responsive.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  Future<void> _launchUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint("Could not launch $urlString");
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      decoration: BoxDecoration(
        color: isDark ? Colors.black.withValues(alpha: 0.3) : Colors.black.withValues(alpha: 0.01),
        border: Border(
          top: BorderSide(
            color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.05),
          ),
        ),
      ),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: ResponsiveLayout(
            mobile: Column(
              children: [
                _buildLogo(),
                const SizedBox(height: 20),
                _buildSocials(),
                const SizedBox(height: 24),
                _buildCopyright(context),
                const SizedBox(height: 12),
                _buildCredits(context),
              ],
            ),
            desktop: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLogo(),
                    const SizedBox(height: 12),
                    _buildCopyright(context),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _buildSocials(),
                    const SizedBox(height: 12),
                    _buildCredits(context),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Text(
      "AS.",
      style: GoogleFonts.outfit(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: AppTheme.primary,
        letterSpacing: 1.5,
      ),
    );
  }

  Widget _buildCopyright(BuildContext context) {
    return Text(
      "© ${DateTime.now().year} ${AppConstants.name}. All Rights Reserved.",
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontSize: 13,
          ),
    );
  }

  Widget _buildCredits(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "Built with ",
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 13,
              ),
        ),
        const Icon(
          Icons.favorite,
          color: Colors.redAccent,
          size: 14,
        ),
        Text(
          " using ",
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 13,
              ),
        ),
        Text(
          "Flutter & Dart",
          style: GoogleFonts.outfit(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppTheme.accent,
          ),
        ),
      ],
    );
  }

  Widget _buildSocials() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildSocialButton(FontAwesomeIcons.linkedinIn, AppConstants.linkedin),
        const SizedBox(width: 16),
        _buildSocialButton(FontAwesomeIcons.github, AppConstants.github),
        const SizedBox(width: 16),
        _buildSocialButton(FontAwesomeIcons.envelope, "mailto:${AppConstants.email}"),
      ],
    );
  }

  Widget _buildSocialButton(IconData icon, String url) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _launchUrl(url),
        child: FaIcon(
          icon,
          size: 16,
          color: AppTheme.primary,
        ),
      ),
    );
  }
}
